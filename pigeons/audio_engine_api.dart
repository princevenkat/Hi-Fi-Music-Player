import 'package:pigeon/pigeon.dart';

@ConfigurePigeon(
  PigeonOptions(
    dartOut: 'lib/core/audio_bridge/generated/audio_engine_api.g.dart',
    dartOptions: DartOptions(),
    dartPackageName: 'hifi_music_player',
    kotlinOut:
        'android/app/src/main/kotlin/com/hifi/musicplayer/hifi_music_player/audio/AudioEngineApi.g.kt',
    kotlinOptions: KotlinOptions(
      package: 'com.hifi.musicplayer.hifi_music_player.audio',
    ),
  ),
)
/// Actual native audio engine build & hardware capability snapshot.
class EngineCapabilities {
  EngineCapabilities({
    required this.oboeLinked,
    required this.aaudioSupported,
    required this.oboeVersion,
    required this.playbackImplemented,
    required this.dsdSupported,
  });

  bool oboeLinked;
  bool aaudioSupported;
  String oboeVersion;
  bool playbackImplemented;
  bool dsdSupported;
}

/// Host API implemented by Android Kotlin + C++ native audio engine.
@HostApi()
abstract class AudioEngineHostApi {
  EngineCapabilities getCapabilities();
  void initializeEngine();
  void disposeEngine();
}

/// Flutter API for asynchronous native engine notifications.
@FlutterApi()
abstract class AudioEngineEventApi {
  void onEngineError(String code, String message);
}
