/// Represents the actual negotiated audio signal path from source to output.
class AudioSignalPath {
  const AudioSignalPath({
    required this.sourceCodec,
    required this.sourceSampleRateHz,
    required this.sourceBitDepth,
    required this.outputDeviceName,
    required this.outputSampleRateHz,
    required this.outputBitDepth,
    required this.isExclusiveMode,
    required this.isDsdActive,
  });

  final String sourceCodec;
  final int sourceSampleRateHz;
  final int sourceBitDepth;
  final String outputDeviceName;
  final int outputSampleRateHz;
  final int outputBitDepth;
  final bool isExclusiveMode;
  final bool isDsdActive;
}
