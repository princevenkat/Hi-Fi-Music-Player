import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/core_providers.dart';
import '../../player/domain/track.dart';

/// Streams all tracks stored in the local Drift SQLite database.
final libraryTracksProvider = StreamProvider<List<Track>>((ref) {
  final repo = ref.watch(libraryRepositoryProvider);
  return repo.watchAllTracks();
});
