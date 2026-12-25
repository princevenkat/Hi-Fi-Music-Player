import 'dart:async';

import 'package:flutter/services.dart';

import '../../../core/audio_bridge/audio_engine_gateway.dart';
import '../../../core/audio_bridge/generated/audio_engine_api.g.dart';
import '../../../core/error/app_failure.dart';
import '../../../core/logging/app_logger.dart';

/// Android Pigeon-backed implementation of [AudioEngineGateway].
class PigeonAudioEngineGateway
    implements AudioEngineGateway, AudioEngineEventApi {
  PigeonAudioEngineGateway({
    required AppLogger logger,
    AudioEngineHostApi? hostApi,
  }) : _logger = logger,
       _hostApi = hostApi ?? AudioEngineHostApi() {
    AudioEngineEventApi.setUp(this);
  }

  final AppLogger _logger;
  final AudioEngineHostApi _hostApi;
  final StreamController<NativeEngineErrorEvent> _errorController =
      StreamController<NativeEngineErrorEvent>.broadcast();

  @override
  Stream<NativeEngineErrorEvent> get errorEvents => _errorController.stream;

  @override
  Future<Result<NativeEngineCapabilities>> getCapabilities() async {
    try {
      final raw = await _hostApi.getCapabilities();
      return Success(
        NativeEngineCapabilities(
          oboeLinked: raw.oboeLinked,
          aaudioSupported: raw.aaudioSupported,
          oboeVersion: raw.oboeVersion,
          playbackImplemented: raw.playbackImplemented,
          dsdSupported: raw.dsdSupported,
        ),
      );
    } on PlatformException catch (e, st) {
      _logger.error('AudioBridge', 'Failed to query capabilities', e, st);
      return Failure(
        AudioEngineFailure(
          message: e.message ?? 'Platform error querying audio capabilities',
          code: e.code,
          cause: e,
        ),
      );
    } catch (e, st) {
      _logger.error('AudioBridge', 'Unexpected capability query error', e, st);
      return Failure(
        UnexpectedFailure(
          message: 'Unexpected error querying audio capabilities',
          cause: e,
        ),
      );
    }
  }

  @override
  Future<Result<void>> initialize() async {
    try {
      await _hostApi.initializeEngine();
      return const Success(null);
    } on PlatformException catch (e, st) {
      _logger.error('AudioBridge', 'Failed to initialize audio engine', e, st);
      return Failure(
        AudioEngineFailure(
          message: e.message ?? 'Failed to initialize audio engine',
          code: e.code,
          cause: e,
        ),
      );
    }
  }

  @override
  Future<Result<void>> dispose() async {
    try {
      await _hostApi.disposeEngine();
      await _errorController.close();
      return const Success(null);
    } on PlatformException catch (e, st) {
      _logger.warning('AudioBridge', 'Error disposing audio engine', e, st);
      return Failure(
        AudioEngineFailure(
          message: e.message ?? 'Failed to dispose audio engine',
          code: e.code,
          cause: e,
        ),
      );
    }
  }

  @override
  void onEngineError(String code, String message) {
    _logger.error('NativeEngine', '[$code] $message');
    if (!_errorController.isClosed) {
      _errorController.add(
        NativeEngineErrorEvent(code: code, message: message),
      );
    }
  }
}
