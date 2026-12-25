import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/amoled_tokens.dart';
import 'player_providers.dart';

/// M1 Player scaffold screen displaying honest native engine telemetry.
class PlayerScreen extends ConsumerWidget {
  const PlayerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final capabilitiesAsync = ref.watch(engineCapabilitiesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Now Playing')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AmoledTokens.spaceMd),
          child: capabilitiesAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => _StatusCard(
              title: 'Native Audio Bridge Unavailable',
              lines: [
                'Status: ${err.toString()}',
                'Playback Engine: Not implemented (M2)',
              ],
            ),
            data: (caps) => _StatusCard(
              title: 'Native Audio Engine Scaffold',
              lines: [
                'Oboe Linked: ${caps.oboeLinked ? 'Yes' : 'No'}',
                'Oboe Version: ${caps.oboeVersion}',
                'AAudio Supported: ${caps.aaudioSupported ? 'Yes' : 'No'}',
                'Playback Implemented: ${caps.playbackImplemented ? 'Yes' : 'Pending M2'}',
                'DSD Output: ${caps.dsdSupported ? 'Yes' : 'Pending M3'}',
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.title, required this.lines});

  final String title;
  final List<String> lines;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AmoledTokens.spaceMd),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: textTheme.titleMedium),
            const SizedBox(height: AmoledTokens.spaceSm),
            for (final line in lines)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Text(line, style: textTheme.labelMedium),
              ),
          ],
        ),
      ),
    );
  }
}
