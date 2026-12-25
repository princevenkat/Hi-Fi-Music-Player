import '../../../core/error/app_failure.dart';
import '../../../core/logging/app_logger.dart';
import '../../../core/storage/app_database.dart' as db;
import '../../player/domain/track.dart';
import '../domain/library_repository.dart';

/// Drift/SQLite-backed implementation of [LibraryRepository].
class DriftLibraryRepository implements LibraryRepository {
  const DriftLibraryRepository({
    required db.AppDatabase database,
    required AppLogger logger,
  }) : _db = database,
       _logger = logger;

  final db.AppDatabase _db;
  final AppLogger _logger;

  @override
  Stream<List<Track>> watchAllTracks() {
    return _db
        .select(_db.tracks)
        .watch()
        .map(
          (rows) => rows
              .map(
                (row) => Track(
                  id: row.id,
                  uri: row.uri,
                  title: row.title,
                  artist: row.artist,
                  album: row.album,
                  duration: Duration(milliseconds: row.durationMs),
                  sampleRateHz: row.sampleRateHz,
                  bitDepth: row.bitDepth,
                  channels: row.channels,
                  codec: row.codec,
                ),
              )
              .toList(growable: false),
        );
  }

  @override
  Future<Result<int>> countTracks() async {
    try {
      final rows = await _db.select(_db.tracks).get();
      return Success(rows.length);
    } catch (e, st) {
      _logger.error('LibraryRepo', 'Failed to count tracks', e, st);
      return Failure(
        DatabaseFailure(
          message: 'Failed to read local music library count',
          cause: e,
        ),
      );
    }
  }
}
