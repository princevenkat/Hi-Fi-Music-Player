# Hi-Fi Music Player — Project Instructions

## Purpose
A local, audiophile-grade Hi-Fi music player built with **Flutter** (UI/application layer) and a **native Kotlin + C++ audio engine** (playback, decoding, DSP).

## Platform Strategy
- **Android first**: Primary target using Android NDK, C++ audio engine, Oboe/AAudio, and Kotlin platform services (`MediaSession`, foreground service, audio focus, storage permissions).
- **iOS later**: Keep Dart domain/presentation layers platform-agnostic and isolate native audio behind a clean platform channel / FFI boundary so an `AVAudioEngine` / CoreAudio backend can be added later.

## Core Architecture
- **Flutter + Riverpod**: Clean Architecture (`core`, `features`, `domain`, `data`, `presentation`) with Riverpod for reactive state management and dependency injection.
- **Native Audio Engine (Kotlin + C++)**:
  - **Oboe / AAudio** low-latency, high-resolution audio output.
  - **FFmpeg** decoding for lossless/lossy formats (FLAC, ALAC, WAV, AIFF, MP3, AAC, Opus, Vorbis, etc.).
  - **DSD support**: Native DSD / DoP (DSD over PCM) or high-quality DSD-to-PCM conversion depending on verified DAC/device capabilities.
  - **DSP pipeline**: Parametric/graphic equalizer, ReplayGain, crossfade/gapless playback, sample-rate/bit-depth reporting.
- **AMOLED Dark UI**: True-black (`#000000`) AMOLED-first dark interface with dynamic album-art accents, responsive layouts, and 60/120fps fluid animations.

## Engineering Standards
- **Performance**: Zero UI jank; zero allocations, locks, or blocking I/O on the real-time C++ audio thread.
- **Security & Privacy**: Offline-first; scoped storage / SAF compliant; no unrequested telemetry; validate all file paths, metadata, and native buffer bounds.
- **Testing & Verification**: Unit tests for Dart domain/providers, widget tests for UI, C++ unit/DSP tests for the audio engine, and integration tests on real Android hardware. Never claim tests pass without running them.
- **Truthfulness**: Never claim unsupported audio hardware/codec capabilities, unverified bit-perfect paths, or unimplemented features. Do not invent package versions; check `pubspec.yaml` / `CMakeLists.txt` / Gradle files when present.

## Project Customizations
- **Rules**: Detailed standards live in `.agents/rules/flutter-standards.md`, `.agents/rules/audio-engine-rules.md`, and `.agents/rules/ui-ux-standards.md`.
- **Skill**: Use `/hifi-player-dev` (`.agents/skills/hifi-player-dev/SKILL.md`) for planning, implementing, debugging, reviewing, testing, and releasing features.
- **Progress**: Track milestones, tasks, known issues, and verified test runs in `PROJECT_PROGRESS.md`.
