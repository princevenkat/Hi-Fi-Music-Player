import '../error/app_failure.dart';

/// Platform-agnostic snapshot of actual native audio engine capabilities.
class NativeEngineCapabilities {
  const NativeEngineCapabilities({
    required this.oboeLinked,
    required this.aaudioSupported,
    required this.oboeVersion,
    required this.playbackImplemented,
    required this.dsdSupported,
  });

  final bool oboeLinked;
  final bool aaudioSupported;
  final String oboeVersion;
  final bool playbackImplemented;
  final bool dsdSupported;
}

/// Asynchronous error event emitted by the native audio engine.
class NativeEngineErrorEvent {
  const NativeEngineErrorEvent({required this.code, required this.message});

  final String code;
  final String message;
}

/// Platform-agnostic gateway between Dart domain/presentation and native audio.
abstract interface class AudioEngineGateway {
  Future<Result<NativeEngineCapabilities>> getCapabilities();
  Future<Result<void>> initialize();
  Future<Result<void>> dispose();
  Stream<NativeEngineErrorEvent> get errorEvents;
}
