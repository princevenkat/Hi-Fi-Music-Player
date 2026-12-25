# Project Progress — Hi-Fi Music Player

> **Status:** Milestone M1 (Project Scaffold) complete and verified. Ready to begin Milestone M2 (Native Audio Engine Core).

## Milestones

| Milestone | Scope | Status | Notes |
| :--- | :--- | :--- | :--- |
| M0: Project Configuration | `GEMINI.md`, `.agents/rules/*`, `.agents/skills/hifi-player-dev/*`, `PROJECT_PROGRESS.md` | Done | Antigravity instructions, rules, and skill setup |
| M1: Project Scaffold | Flutter app skeleton, Clean Architecture folders, Riverpod, GoRouter, Drift DB, AMOLED theme, Pigeon bridge, Android NDK/CMake/Oboe wiring | Done | Verified `flutter analyze`, `flutter test`, and `assembleDebug` with `libhifi_audio_engine.so` + `liboboe.so` |
| M2: Native Audio Engine Core | C++ Oboe/AAudio output, ring buffer, FFmpeg decoder, gapless playback, Kotlin `MediaSession` service | Pending | Next milestone |
| M3: Hi-Fi & DSP Features | Parametric EQ, ReplayGain, DSD/DoP handling, bit-depth/sample-rate telemetry | Pending | Report only verified device capabilities |
| M4: Library & Metadata | Local storage/SAF scanning, TagLib/FFmpeg metadata & artwork caching, playlists/queue | Pending | |
| M5: AMOLED UI/UX | True-black theme, Now Playing, mini-player, library views, EQ & audio path inspector | Pending | 60/120fps target |
| M6: Testing & Release | Dart/Flutter tests, C++ DSP tests, Android device profiling, release signing | Pending | |

## Completed Features (M1)
- Flutter 3.32.5 / Dart 3.8.1 Android-first project initialized (`hifi_music_player`).
- Feature-first Clean Architecture (`lib/core/` + `lib/features/{player,library,equalizer,settings}/{domain,data,presentation}`).
- Riverpod (`flutter_riverpod 3.3.2`) + `GoRouter 17.0.0` responsive shell (`NavigationBar` / `NavigationRail` at `600dp`).
- Drift (`drift 2.29.0` + `sqlite3_flutter_libs 0.5.42`) local SQLite database (`Tracks`, `Playlists`, `PlaylistTracks`).
- AMOLED dark theme (`#000000` canvas, `#0A0A0C`/`#121216`/`#1C1C22` surfaces, `tabularFigures` telemetry styles).
- Pigeon (`pigeon 26.1.0`) Dart ↔ Kotlin bridge contract (`AudioEngineHostApi`, `AudioEngineEventApi`) + `AudioEngineGateway` abstraction.
- Android Kotlin (`NativeAudioBridge`, `AudioServiceCoordinator`) + C++17 CMake (`CMake 3.22.1`, NDK `27.0.12077973`) + Oboe (`com.google.oboe:oboe:1.9.3` via Prefab).
- Portable C++17 core (`engine_config.h`, `engine_state.h`, lock-free `SpscRingBuffer`) separated from Android Oboe/JNI layer.
- Core `AppConfig`, `AppFailure`/`Result`, `AppLogger`, and `AudioFormatters`.
- Unit, widget, and integration test scaffolding.

## Pending Work
- **M2:** Implement Oboe/AAudio output stream lifecycle, FFmpeg decoding on dedicated decoder thread, lock-free SPSC ring-buffer playback, gapless pre-buffering, and Kotlin `MediaSession` foreground service.
- **M3:** Implement Parametric EQ, ReplayGain, DSD-to-PCM / DoP handling, and real signal-path telemetry.
- **M4:** Implement SAF/MediaStore scanning and metadata/artwork extraction.

## Known Issues / Notes
- Building Android debug APK with Prefab (`prefab = true` for Oboe) on Flutter 3.32.5 requires `--target-platform android-arm64,android-arm,android-x64` to avoid Gradle attempting to resolve the deprecated `io.flutter:x86_profile` artifact.

## Test Results
- `dart format lib test integration_test pigeons`: 0 formatting issues.
- `flutter analyze`: No issues found.
- `flutter test`: 5/5 tests passed (`audio_formatters_test.dart`, `drift_library_repository_test.dart`, `app_shell_test.dart`).
- `flutter build apk --debug --target-platform android-arm64,android-arm,android-x64`: Succeeded (`build/app/outputs/flutter-apk/app-debug.apk`).
