import 'dart:async';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifi_music_player/app.dart';
import 'package:hifi_music_player/core/audio_bridge/audio_engine_gateway.dart';
import 'package:hifi_music_player/core/error/app_failure.dart';
import 'package:hifi_music_player/core/providers/core_providers.dart';
import 'package:hifi_music_player/core/storage/app_database.dart';
import 'package:hifi_music_player/core/theme/amoled_tokens.dart';

class _FakeAudioEngineGateway implements AudioEngineGateway {
  final _errors = StreamController<NativeEngineErrorEvent>.broadcast();

  @override
  Stream<NativeEngineErrorEvent> get errorEvents => _errors.stream;

  @override
  Future<Result<NativeEngineCapabilities>> getCapabilities() async {
    return const Success(
      NativeEngineCapabilities(
        oboeLinked: true,
        aaudioSupported: true,
        oboeVersion: '1.9.3',
        playbackImplemented: false,
        dsdSupported: false,
      ),
    );
  }

  @override
  Future<Result<void>> initialize() async => const Success(null);

  @override
  Future<Result<void>> dispose() async {
    await _errors.close();
    return const Success(null);
  }
}

void main() {
  testWidgets('renders AMOLED shell and honest engine capability scaffold', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(db),
          audioEngineGatewayProvider.overrideWith(
            (ref) => _FakeAudioEngineGateway(),
          ),
        ],
        child: const HiFiMusicPlayerApp(),
      ),
    );

    await tester.pumpAndSettle();

    final scaffold = tester.widget<Scaffold>(find.byType(Scaffold).last);
    expect(
      Theme.of(
        tester.element(find.byType(Scaffold).last),
      ).scaffoldBackgroundColor,
      AmoledTokens.bgCanvas,
    );
    expect(scaffold, isNotNull);

    expect(find.text('Library'), findsWidgets);

    await tester.tap(find.text('Player'));
    await tester.pumpAndSettle();

    expect(find.text('Native Audio Engine Scaffold'), findsOneWidget);
    expect(find.text('Oboe Linked: Yes'), findsOneWidget);
    expect(find.text('Playback Implemented: Pending M2'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(Duration.zero);
  });
}
