# Testing & Verification Reference

> **Rule:** Never claim any test, analyzer, or benchmark passed unless you executed it after your final edit and observed all reported cases pass.

## 1. Dart & Flutter Tests

- **Static Analysis & Formatting**:
  - `flutter analyze`
  - `dart format --output=none --set-exit-if-changed .`
- **Unit Tests (`test/unit/`)**:
  - Domain use cases, failure mapping, ReplayGain/metadata formatters, queue/shuffle logic.
  - Riverpod provider state transitions using `ProviderContainer` with fake `AudioEngineGateway` overrides.
- **Widget Tests (`test/widget/`)**:
  - Now Playing, Mini-Player, Equalizer, and Library screens: verify semantics labels, `48x48 dp` hit targets, error states, and reduced-motion behavior.
- **Command**:
  - `flutter test` (or `flutter test test/<path>` for targeted runs).

## 2. Native C++ Audio Engine Tests

- **Unit & DSP Tests** (host-compilable C++ tests via CMake/CTest + GoogleTest or Catch2):
  - Lock-free SPSC ring buffer: wrap-around, partial read/write, empty/full boundary conditions.
  - Biquad EQ & limiter: frequency response sanity, zero NaN/Inf output, clipping prevention on +12 dB input.
  - DSD-to-PCM decimator: output sample count, DC/nyquist attenuation, zero NaN/Inf.
  - Format converters (`float` <-> `I16`, `I24`, `I32`).
- **Thread Sanitizer / Address Sanitizer** (on host C++ test builds where supported):
  - Verify SPSC ring buffer and state transitions have zero data races or out-of-bounds accesses.

## 3. Android Instrumentation & Hardware Verification

- **Physical Device Checklist** (emulator audio does not validate real DAC/AAudio behavior):
  - [ ] Play 16-bit/44.1kHz, 24-bit/96kHz+, and DSD (`.dsf`/`.dff`) files.
  - [ ] Verify gapless transition between consecutive album tracks (no audible click or silence gap).
  - [ ] Verify background playback with screen off (`MediaSession` notification controls, lock-screen metadata).
  - [ ] Test headset/Bluetooth/USB DAC plug and unplug (`ACTION_AUDIO_BECOMING_NOISY` pauses or reroutes cleanly without crash).
  - [ ] Verify Signal Path Inspector reports real `AudioDeviceInfo` / Oboe stream parameters.
  - [ ] Profile frame times (`flutter run --profile`) and native `XRunCount` (0 underruns during normal UI scrolling).
