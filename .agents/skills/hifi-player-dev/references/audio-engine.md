# Native Audio Engine Reference (Kotlin + C++ + Oboe + FFmpeg)

## 1. Threading Model

1. **Android Main Thread (Kotlin)**:
   - Handles `MethodChannel` calls, `MediaSession` callbacks, `AudioManager` focus/routing, and SAF URI -> file descriptor (`ParcelFileDescriptor.detachFd()`) handoff.
   - Never performs file decoding or blocking C++ waits.
2. **Decoder & Preparation Thread (C++ `std::thread`)**:
   - Owns FFmpeg `AVFormatContext`, `AVCodecContext`, `SwrContext` (or custom float converter), and DSD decoder state.
   - Reads from FD (`avformat_open_input` via custom `AVIOContext` reading `pread`/`read` on the dup'd FD, closing it cleanly on track unload).
   - Decodes audio into `float` PCM, applies ReplayGain/DSP or queues into the lock-free SPSC ring buffer.
   - Pre-opens the next queued track before EOF for gapless playback.
3. **Real-Time Audio Callback Thread (Oboe `onAudioReady`)**:
   - **Hard real-time rules**: No heap allocation, no locks/mutexes, no file I/O, no JNI, no exceptions, no logging.
   - Reads `float` frames from the active SPSC ring buffer, runs lock-free atomic-parameter biquad EQ + soft limiter, converts to negotiated Oboe `AudioFormat` (`Float` or `I16`/`I24`/`I32`), and writes to `audioData`.
   - On ring-buffer underrun: zero-fill remaining frames and increment `std::atomic<uint64_t> underrunCount`.

## 2. Oboe / AAudio Stream Configuration

- Use `oboe::AudioStreamBuilder`:
  - `setDirection(oboe::Direction::Output)`
  - `setUsage(oboe::Usage::Media)`
  - `setContentType(oboe::ContentType::Music)`
  - `setAudioApi(oboe::AudioApi::AAudio)` (Oboe falls back to OpenSL ES if AAudio is unavailable)
  - `setFormatConversionAllowed(true)` / `setSampleRateConversionQuality(oboe::SampleRateConversionQuality::Best)` only when hardware does not match source rate.
  - Prefer `SharingMode::Shared` by default; allow `SharingMode::Exclusive` only as an opt-in setting and fall back to `Shared` if rejected.
- **Stream Disconnect / Reroute**:
  - Implement `onErrorAfterClose` to detect headphone/USB DAC disconnect, close/recreate the stream for the new `AudioDeviceInfo`, and emit an updated `AudioSignalPath` event to Kotlin/Flutter.

## 3. FFmpeg Decoding & Format Support

- Supported container/codec targets: FLAC, ALAC, WAV, AIFF, WavPack, APE, MP3, AAC, Ogg Vorbis, Opus, DSD (`.dsf`, `.dff`).
- Always check `avcodec_receive_frame` / `avcodec_send_packet` return codes (`AVERROR(EAGAIN)`, `AVERROR_EOF`, fatal errors) and propagate decode errors cleanly without crashing.
- **Gapless Playback**:
  - Respect encoder delay / padding metadata (e.g., LAME/iTunSMPB gapless tags) when present.
  - Pre-buffer the next track into a secondary ring buffer; when the current track's ring buffer drains at EOF, switch atomically on the audio thread if sample rate & channel count match, or signal a seamless stream reconfigure if they differ.

## 4. DSP Pipeline & Headroom

- Process internally in 32-bit `float` (`[-1.0, 1.0]` nominal).
- **Parametric EQ**: Cascade of Direct Form II Transposed biquad filters (peaking, low-shelf, high-shelf). Update coefficients double-buffered or via atomic generation counter so the audio thread never reads half-updated filter coefficients.
- **Headroom & Limiter**: Apply negative preamp equal to max positive EQ boost (or user-configured preamp) plus a lookahead/soft-clipper stage to prevent harsh digital clipping.

## 5. DSD (DSF / DFF) Handling

- **Baseline Path (Universal)**: Decode 1-bit DSD64/128/256 to 24/32-bit PCM using a multi-stage FIR decimation low-pass filter to attenuate ultrasonic DSD noise before resampling/output.
- **DoP / Native DSD**: Only activate when the Android output device (e.g., USB DAC via AAudio/USB audio) explicitly reports compatible format/sample-rate support. Always report the actual active mode (`DSD-to-PCM` vs. `DoP` vs. `Native DSD`) to the UI.
