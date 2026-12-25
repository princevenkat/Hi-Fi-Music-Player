import 'package:flutter/foundation.dart';

/// Build/runtime environment for the Hi-Fi Music Player.
enum AppEnvironment { development, profile, production }

/// Immutable application environment configuration.
@immutable
class AppConfig {
  const AppConfig({
    required this.environment,
    required this.enableVerboseLogging,
    required this.enableEngineDiagnostics,
  });

  factory AppConfig.fromRuntime() {
    if (kReleaseMode) {
      return const AppConfig(
        environment: AppEnvironment.production,
        enableVerboseLogging: false,
        enableEngineDiagnostics: false,
      );
    }
    if (kProfileMode) {
      return const AppConfig(
        environment: AppEnvironment.profile,
        enableVerboseLogging: false,
        enableEngineDiagnostics: true,
      );
    }
    return const AppConfig(
      environment: AppEnvironment.development,
      enableVerboseLogging: true,
      enableEngineDiagnostics: true,
    );
  }

  final AppEnvironment environment;
  final bool enableVerboseLogging;
  final bool enableEngineDiagnostics;
}
