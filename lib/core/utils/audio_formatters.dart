/// Pure Dart formatters for durations and audio signal metadata.
abstract final class AudioFormatters {
  /// Formats a [Duration] as `m:ss` or `h:mm:ss`.
  static String formatDuration(Duration duration) {
    final totalSeconds = duration.inSeconds.clamp(0, 86400 * 99);
    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;

    final secStr = seconds.toString().padLeft(2, '0');
    if (hours > 0) {
      final minStr = minutes.toString().padLeft(2, '0');
      return '$hours:$minStr:$secStr';
    }
    return '$minutes:$secStr';
  }

  /// Formats a sample rate in Hz as kHz (e.g., `44100` -> `44.1 kHz`).
  static String formatSampleRate(int sampleRateHz) {
    if (sampleRateHz <= 0) return '-- kHz';
    final khz = sampleRateHz / 1000.0;
    if (khz == khz.roundToDouble()) {
      return '${khz.toInt()} kHz';
    }
    return '${khz.toStringAsFixed(1)} kHz';
  }

  /// Formats bit depth (e.g., `24` -> `24-bit`).
  static String formatBitDepth(int bitDepth) {
    if (bitDepth <= 0) return '--bit';
    return '$bitDepth-bit';
  }
}
