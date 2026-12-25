import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/audio_bridge/audio_engine_gateway.dart';
import '../../../core/providers/core_providers.dart';

/// Queries actual native Oboe / AAudio scaffold capabilities.
final engineCapabilitiesProvider = FutureProvider<NativeEngineCapabilities>((
  ref,
) async {
  final gateway = ref.watch(audioEngineGatewayProvider);
  final result = await gateway.getCapabilities();
  return result.when(
    success: (capabilities) => capabilities,
    failure: (failure) => throw StateError(failure.message),
  );
});
