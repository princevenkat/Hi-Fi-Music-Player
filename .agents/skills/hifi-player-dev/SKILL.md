---
name: hifi-player-dev
description: >-
  End-to-end development workflow for the Flutter + Riverpod + native Kotlin/C++
  (Oboe/AAudio, FFmpeg, DSP, DSD) Hi-Fi Music Player. Use when planning,
  implementing, debugging, reviewing, testing, or releasing any feature or
  audio-engine component of this project (invocable via /hifi-player-dev).
---

# Hi-Fi Music Player Development Skill

Use this skill for all engineering work on the Hi-Fi Music Player. Before writing code, inspect existing files (`pubspec.yaml`, `CMakeLists.txt`, `build.gradle*`, `PROJECT_PROGRESS.md`)—never invent package versions, symbol names, or test results.

## Reference Documentation

Load only the reference files relevant to your current task:
- **System & Flutter Architecture**: [architecture.md](./references/architecture.md)
- **Native Audio Engine (C++ / Kotlin / Oboe / FFmpeg / DSP / DSD)**: [audio-engine.md](./references/audio-engine.md)
- **AMOLED UI/UX Design System**: [ui-design.md](./references/ui-design.md)
- **Testing & Verification Strategy**: [testing.md](./references/testing.md)

---

## Workflows

### 1. Planning
1. Read `PROJECT_PROGRESS.md` to check current milestones, pending work, and known issues.
2. Read the relevant reference doc(s) above.
3. Break the task into vertical slices across layers:
   - Native C++ / Kotlin contract (if audio/platform-related)
   - Dart `domain` (entities, repository interfaces, use cases)
   - Dart `data` (repository impls, bridge adapters, local cache)
   - Dart `presentation` (Riverpod providers, AMOLED UI widgets)
4. Verify platform scope: **Android first**, keeping `domain` and `presentation` platform-agnostic for future iOS support.
5. Define explicit acceptance criteria and verification commands before starting implementation.

### 2. Implementing
1. **Native Audio Engine**: Follow [audio-engine.md](./references/audio-engine.md) and `.agents/rules/audio-engine-rules.md`. Keep `onAudioReady` strictly lock-free, allocation-free, and I/O-free.
2. **Flutter / Riverpod**: Follow [architecture.md](./references/architecture.md) and `.agents/rules/flutter-standards.md`. Keep providers granular; use `ref.select` and background `Isolate`s for heavy work.
3. **AMOLED UI**: Follow [ui-design.md](./references/ui-design.md) and `.agents/rules/ui-ux-standards.md`. Use `#000000` canvas, tabular numerals, `48x48 dp` minimum touch targets, and honest signal-path telemetry.
4. Keep changes minimal, modular, and free of duplicated logic.

### 3. Debugging
1. **Audio glitches / underruns / distortion**:
   - Check Oboe `XRunCount` (underruns), ring-buffer fill levels, and callback duration vs. burst size.
   - Audit `onAudioReady` for accidental allocations, locks, or JNI calls.
   - Verify FFmpeg decoded sample format (`AVSampleFormat`) matches the converter input and DSP headroom/limiter is active.
2. **UI jank / frame drops**:
   - Check for over-broad `ref.watch` rebuilds on high-frequency position streams.
   - Wrap animated painters/marquees in `RepaintBoundary` and verify artwork decoding uses bounded dimensions.
3. **Android lifecycle / routing bugs**:
   - Verify `AudioFocus`, `ACTION_AUDIO_BECOMING_NOISY`, foreground service notification state, and `onErrorAfterClose` stream recovery on headset/USB DAC plug/unplug.

### 4. Reviewing
Verify every diff against these gates:
- [ ] Clean Architecture boundaries respected (no Flutter/platform imports in `domain`).
- [ ] Audio thread safety verified (no locks, allocations, I/O, or JNI in `onAudioReady`).
- [ ] Capability honesty: UI/telemetry only reports actual negotiated sample rate, bit depth, DSD mode, and sharing mode.
- [ ] Security & privacy: SAF/scoped storage URIs and native buffer bounds validated; no unrequested network calls.
- [ ] `dart analyze`, C++ warnings, and relevant tests pass after the final edit.

### 5. Testing
Follow [testing.md](./references/testing.md):
- Run `flutter analyze` and `flutter test` for Dart/Flutter changes.
- Run C++ unit/DSP tests (CTest/GoogleTest or host build) for audio engine changes.
- Test on a real Android device (internal speaker, wired/BT, USB DAC if available) for Oboe/AAudio, background playback, and gapless transitions.
- Record **only actually observed results** in `PROJECT_PROGRESS.md`.

### 6. Releasing
1. Confirm all tests and static checks pass on the release candidate commit.
2. Verify Android `AndroidManifest.xml` permissions (foreground service media playback, storage/media audio read) are minimal and accurate.
3. Verify ProGuard/R8 rules preserve JNI/Kotlin bridge symbols and native `.so` stripping/debug symbols are configured.
4. Build release bundle/APK (`flutter build appbundle` / `flutter build apk --release`) and smoke-test on physical hardware.
5. Update `PROJECT_PROGRESS.md` with release milestone status.
