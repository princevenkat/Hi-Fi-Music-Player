/// Pure Dart parametric EQ band specification.
class EqBand {
  const EqBand({
    required this.frequencyHz,
    required this.gainDb,
    required this.qFactor,
  });

  final double frequencyHz;
  final double gainDb;
  final double qFactor;
}

/// Pure Dart DSP / Equalizer settings.
class DspSettings {
  const DspSettings({
    required this.enabled,
    required this.preampDb,
    required this.bands,
  });

  final bool enabled;
  final double preampDb;
  final List<EqBand> bands;
}
