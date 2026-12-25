import 'package:flutter/material.dart';

import '../../../core/theme/amoled_tokens.dart';

/// M1 Equalizer & DSP placeholder (implementation scheduled for M3).
class EqualizerScreen extends StatelessWidget {
  const EqualizerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Equalizer & DSP')),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AmoledTokens.spaceLg),
            child: Text(
              'Parametric EQ, ReplayGain, and headroom limiter arrive in M3.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ),
      ),
    );
  }
}
