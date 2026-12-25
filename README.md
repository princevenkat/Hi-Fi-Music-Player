# Hi-Fi Music Player

An offline-first, audiophile-grade local music player built with **Flutter** (Clean Architecture + Riverpod + GoRouter + Drift) and a **native Kotlin + C++17 audio engine** (Oboe / AAudio).

## Current Status
- **Milestone M1 (Project Scaffold):** Complete.
- **Target Platform:** Android first (`arm64-v8a`, `armeabi-v7a`, `x86_64`), keeping Dart `domain` and `presentation` layers platform-agnostic for future iOS support.

## Architecture
- `lib/core/`: AMOLED design tokens & theme (`#000000` canvas), typed `AppFailure`/`Result`, structured `AppLogger`, `AppConfig`, Drift SQLite `AppDatabase`, `GoRouter` navigation shell, and platform-agnostic `AudioEngineGateway`.
- `lib/features/`: Feature-first Clean Architecture (`player`, `library`, `equalizer`, `settings`) with `domain`, `data`, and `presentation` layers.
- `pigeons/audio_engine_api.dart`: Type-safe Dart ↔ Kotlin Pigeon bridge contract.
- `android/app/src/main/kotlin/.../audio/`: `NativeAudioBridge` (JNI + Pigeon `AudioEngineHostApi`) and `AudioServiceCoordinator`.
- `android/app/src/main/cpp/`:
  - `core/`: Portable C++17 headers (`engine_config.h`, `engine_state.h`, lock-free `SpscRingBuffer`).
  - `android/`: Android-specific Oboe scaffold (`oboe_output_scaffold.*`) and `jni_bridge.cpp`.

## Development & Build Commands
```powershell
flutter pub get
dart run pigeon --input pigeons/audio_engine_api.dart
dart run build_runner build --delete-conflicting-outputs
dart format --output=none --set-exit-if-changed lib test integration_test pigeons
flutter analyze
flutter test
flutter build apk --debug --target-platform android-arm64,android-arm,android-x64
```

> **Note:** On Flutter 3.32.5 with Prefab enabled (`com.google.oboe:oboe:1.9.3`), pass `--target-platform android-arm64,android-arm,android-x64` when building debug APKs so Gradle does not attempt to resolve the deprecated `io.flutter:x86_profile` artifact.
