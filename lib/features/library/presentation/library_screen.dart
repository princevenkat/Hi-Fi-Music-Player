import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/amoled_tokens.dart';
import '../../../core/utils/audio_formatters.dart';
import 'library_providers.dart';

/// Local music library screen backed by Drift SQLite.
class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tracksAsync = ref.watch(libraryTracksProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Library')),
      body: SafeArea(
        child: tracksAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(AmoledTokens.spaceMd),
              child: Text('Library error: $err'),
            ),
          ),
          data: (tracks) {
            if (tracks.isEmpty) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(AmoledTokens.spaceLg),
                  child: Text(
                    'Local library database initialized.\nStorage scanning arrives in M4.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              );
            }
            return ListView.builder(
              itemCount: tracks.length,
              itemBuilder: (context, index) {
                final track = tracks[index];
                return ListTile(
                  title: Text(track.title),
                  subtitle: Text('${track.artist} • ${track.album}'),
                  trailing: Text(
                    AudioFormatters.formatDuration(track.duration),
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
