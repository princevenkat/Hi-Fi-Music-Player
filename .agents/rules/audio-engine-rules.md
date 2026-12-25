# Native Audio Engine Rules (Kotlin & C++)

## Architecture & Boundaries
- **Kotlin Layer (Android Platform)**:
  - Owns `MediaSession`, foreground playback service & notification, audio focus (`AudioManager`), noisy-audio (`ACTION_AUDIO_BECOMING_NOISY`), Bluetooth/USB DAC device routing callbacks, and Scoped Storage / SAF file descriptor resolution (`ParcelFileDescriptor` -> `dup()`/`detachFd()` passed safely to C++).
- **C++ Layer (Audio Core)**:
  - Owns Oboe/AAudio stream lifecycle, lock-free ring buffers, FFmpeg demuxing/decoding, sample format conversion, DSP/EQ pipeline, DSD handling, and gapless track pre-buffering.
- **Dart ↔ Native Contract**:
  - Control commands and state/telemetry events cross a well-defined bridge (Kotlin `MethodChannel`/`EventChannel` or `dart:ffi` for low-overhead telemetry). Never expose raw C++ pointers to Flutter UI widgets.

## Oboe / AAudio Playback
- Prefer `oboe::AudioApi::AAudio` on Android 8.1+ (API 27+) with automatic OpenSL ES fallback via Oboe when AAudio is unavailable or unstable on a device.
- Request `PerformanceMode::LowLatency` or `PowerSaving` appropriately (for Hi-Fi music playback, prioritize glitch-free stability and larger burst buffers over ultra-low game latency; use `SharingMode::Exclusive` only when verified supported and requested, with `Shared` fallback).
- Query and honor the device's native sample rate, channel count, and supported encodings (`I16`, `Float`, `I24`/`I32` packed where supported); handle stream disconnect/reroute (`onErrorAfterClose`) by cleanly reopening the stream.

## Decoder Management & PCM Processing
- Run FFmpeg demuxing and decoding on a dedicated **decoder worker thread**, never on the Oboe audio callback thread and never on the Android main/UI thread.
- Normalize decoded PCM into a canonical internal processing format (e.g., 32-bit float or 64-bit float for DSP headroom) before applying gain, EQ, or resampling, then convert/dither to the output stream's negotiated format.
- Support gapless playback by pre-opening and pre-decoding the next track into a secondary ring buffer or seamless decoder queue before the current track's EOF, matching sample rate/format or cleanly reconfiguring the stream at track boundary.

## DSP, Equalizer & DSD
- Implement EQ (biquad IIR parametric bands) and ReplayGain/preamp with headroom management and soft-clipping/limiter protection to prevent digital clipping.
- **DSD (DSF / DFF)**:
  - Support DSD-to-PCM decimation (with proper low-pass filtering for ultrasonic quantization noise) as the baseline universal path.
  - Only enable DoP (DSD over PCM) or native DSD output when the connected USB DAC / Android audio path explicitly reports support; otherwise fall back to DSD-to-PCM and report the actual active mode.

## Audio-Thread Safety & Buffer Management
- **Strict Real-Time Rules inside `onAudioReady`**:
  - NO heap allocations (`new`, `malloc`, `std::vector` resize, `std::string`).
  - NO mutexes, condition variables, or blocking locks (`std::mutex::lock`).
  - NO file I/O, JNI calls, logging, or exceptions.
- Use lock-free SPSC (Single-Producer, Single-Consumer) ring buffers with `std::atomic` acquire/release memory ordering between the decoder thread and the audio callback.
- Pre-allocate all DSP state, scratch buffers, and resampler contexts during stream/track initialization.
- On underrun, zero-fill remaining output frames cleanly and increment an atomic underrun counter for diagnostics.

## Capability & Truthfulness Rule
- **Never claim unsupported audio capabilities.**
- Always report the **actual** negotiated output sample rate, bit depth, channel count, sharing mode, and DSD/bit-perfect status observed from Android `AudioDeviceInfo` / Oboe stream properties—never hardcode or fabricate "bit-perfect" or "192kHz/32-bit" badges when Android's mixer is resampling.
