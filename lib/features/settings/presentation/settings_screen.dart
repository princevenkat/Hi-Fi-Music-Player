import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/core_providers.dart';
import '../../../core/theme/amoled_tokens.dart';

/// Application settings & diagnostics screen.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AmoledTokens.spaceMd),
          children: [
            Card(
              child: ListTile(
                title: const Text('Environment'),
                subtitle: Text(config.environment.name),
              ),
            ),
            const SizedBox(height: AmoledTokens.spaceSm),
            Card(
              child: ListTile(
                title: const Text('Engine Diagnostics'),
                subtitle: Text(
                  config.enableEngineDiagnostics ? 'Enabled' : 'Disabled',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
