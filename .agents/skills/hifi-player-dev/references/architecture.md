# Architecture Reference — Flutter + Riverpod + Native Bridge

## 1. High-Level System Architecture

```text
+-------------------------------------------------------------------+
|                     Flutter Presentation Layer                    |
|  AMOLED Screens, Now Playing, Library, EQ, Signal-Path Inspector  |
|                (Riverpod Consumers + ref.select)                  |
+---------------------------------+---------------------------------+
                                  |
+---------------------------------v---------------------------------+
|                    Riverpod State & Domain Layer                  |
|  AsyncNotifier / Notifier / StreamProvider | Entities & UseCases  |
|         (100% Platform-Agnostic — Android & Future iOS)           |
+---------------------------------+---------------------------------+
                                  |
+---------------------------------v---------------------------------+
|                     Data & Platform Bridge Layer                  |
|  AudioEngineGateway (abstract) -> AndroidAudioGateway / IosStub   |
|  MethodChannel (control) + EventChannel / FFI (telemetry)         |
+---------------------------------+---------------------------------+
                                  |
+---------------------------------v---------------------------------+
|                  Android Native Layer (Kotlin + C++)              |
|  Kotlin: MediaSession, Foreground Service, AudioFocus, SAF/FD     |
|  C++:    JNI -> EngineController -> Decoder -> DSP -> Oboe/AAudio |
+-------------------------------------------------------------------+
```

## 2. Recommended Flutter Directory Layout

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── theme/              # AMOLED colors, typography, ThemeData
│   ├── error/              # AppFailure sealed hierarchy, Result types
│   ├── audio_bridge/       # Platform-agnostic AudioEngineGateway interface
│   ├── storage/            # Local DB / artwork cache abstractions
│   └── utils/              # Formatters (duration, sample rate, bit depth)
└── features/
    ├── player/
    │   ├── domain/         # Track, PlaybackState, AudioSignalPath, UseCases
    │   ├── data/           # AndroidAudioEngineGateway, queue persistence
    │   └── presentation/   # player_providers.dart, NowPlayingScreen, MiniPlayer
    ├── library/
    │   ├── domain/         # Album, Artist, Folder, Playlist, LibraryRepo
    │   ├── data/           # MediaStore/SAF scanner, metadata cache
    │   └── presentation/   # library_providers.dart, LibraryScreen, Search
    ├── equalizer/
    │   ├── domain/         # EqBand, EqPreset, DspSettings
    │   ├── data/           # Native DSP bridge, preset storage
    │   └── presentation/   # eq_providers.dart, EqualizerScreen
    └── settings/
        ├── domain/         # AudioOutputPrefs, ThemePrefs
        ├── data/           # SharedPreferences / local settings repo
        └── presentation/   # SettingsScreen
```

## 3. Riverpod Provider Design Guidelines

- **Separate update frequencies**:
  - `playbackPositionProvider` (`StreamProvider<Duration>`): emits ~10–15 Hz only while playing; watched only by the seekbar and timestamp text.
  - `currentTrackProvider` (`NotifierProvider` or `StreamProvider<Track?>`): emits only on track change.
  - `playbackStatusProvider` (`NotifierProvider<PlaybackStatus>`): play/pause/buffering/error state.
  - `audioSignalPathProvider` (`StreamProvider<AudioSignalPath>`): source codec/rate/bits -> DSP -> actual output device/rate/bits/sharing mode.
- **Dependency Injection**:
  - Expose `audioEngineGatewayProvider` at the root so unit/widget tests can override it with a fake/mock implementation without touching native code.

## 4. Platform Bridge Contract (Android First, iOS Later)

Define a pure Dart `AudioEngineGateway` interface in `lib/core/audio_bridge/`:
- **Commands**: `loadAndPlay(TrackSource)`, `prepareNext(TrackSource)` (gapless), `pause()`, `resume()`, `seek(Duration)`, `setEqBands(List<EqBand>)`, `setPreamp(double db)`, `setReplayGainMode(...)`, `setOutputPreference(...)`, `dispose()`.
- **Streams**: `playbackEvents`, `positionTicks`, `signalPathTelemetry`, `engineErrors`.
- **Android implementation**: Uses Kotlin `MethodChannel` + `EventChannel` (and optional `dart:ffi` for high-rate visualizer/FFT spectrum data) delegating to the foreground `MediaSessionService` and C++ engine.
- **iOS future path**: Implement `IosAudioEngineGateway` backed by `AVAudioEngine` / CoreAudio without changing `domain` or `presentation`.
