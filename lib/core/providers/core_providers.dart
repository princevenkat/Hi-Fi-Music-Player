import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/library/data/drift_library_repository.dart';
import '../../features/library/domain/library_repository.dart';
import '../../features/player/data/pigeon_audio_engine_gateway.dart';
import '../audio_bridge/audio_engine_gateway.dart';
import '../config/app_env.dart';
import '../logging/app_logger.dart';
import '../storage/app_database.dart';

final appConfigProvider = Provider<AppConfig>((ref) {
  return AppConfig.fromRuntime();
});

final appLoggerProvider = Provider<AppLogger>((ref) {
  final config = ref.watch(appConfigProvider);
  return AppLogger(verboseEnabled: config.enableVerboseLogging);
});

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final audioEngineGatewayProvider = Provider<AudioEngineGateway>((ref) {
  final logger = ref.watch(appLoggerProvider);
  final gateway = PigeonAudioEngineGateway(logger: logger);
  ref.onDispose(gateway.dispose);
  return gateway;
});

final libraryRepositoryProvider = Provider<LibraryRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  final logger = ref.watch(appLoggerProvider);
  return DriftLibraryRepository(database: db, logger: logger);
});
