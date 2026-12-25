import 'package:flutter_test/flutter_test.dart';
import 'package:hifi_music_player/core/utils/audio_formatters.dart';

void main() {
  group('AudioFormatters', () {
    test('formats short and long durations accurately', () {
      expect(AudioFormatters.formatDuration(Duration.zero), '0:00');
      expect(
        AudioFormatters.formatDuration(const Duration(minutes: 4, seconds: 7)),
        '4:07',
      );
      expect(
        AudioFormatters.formatDuration(
          const Duration(hours: 1, minutes: 2, seconds: 3),
        ),
        '1:02:03',
      );
    });

    test('formats sample rates and bit depths', () {
      expect(AudioFormatters.formatSampleRate(44100), '44.1 kHz');
      expect(AudioFormatters.formatSampleRate(96000), '96 kHz');
      expect(AudioFormatters.formatSampleRate(0), '-- kHz');
      expect(AudioFormatters.formatBitDepth(24), '24-bit');
      expect(AudioFormatters.formatBitDepth(0), '--bit');
    });
  });
}
