import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hifi_music_player/core/error/app_failure.dart';
import 'package:hifi_music_player/core/logging/app_logger.dart';
import 'package:hifi_music_player/core/storage/app_database.dart';
import 'package:hifi_music_player/features/library/data/drift_library_repository.dart';

void main() {
  late AppDatabase db;
  late DriftLibraryRepository repo;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repo = DriftLibraryRepository(
      database: db,
      logger: const AppLogger(verboseEnabled: false),
    );
  });

  tearDown(() async {
    await db.close();
  });

  test('empty database returns zero tracks', () async {
    final result = await repo.countTracks();
    expect(result, isA<Success<int>>());
    expect((result as Success<int>).value, 0);
  });

  test('inserted track is emitted by watchAllTracks', () async {
    await db
        .into(db.tracks)
        .insert(
          TracksCompanion.insert(
            uri: 'content://media/external/audio/1',
            title: 'Test FLAC Track',
            addedAtMs: 1700000000000,
          ),
        );

    final tracks = await repo.watchAllTracks().first;
    expect(tracks, hasLength(1));
    expect(tracks.first.title, 'Test FLAC Track');
  });
}
