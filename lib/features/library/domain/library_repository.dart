import '../../../core/error/app_failure.dart';
import '../../player/domain/track.dart';

/// Platform-agnostic contract for querying and updating the local music library.
abstract interface class LibraryRepository {
  Stream<List<Track>> watchAllTracks();
  Future<Result<int>> countTracks();
}
