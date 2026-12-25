/// Pure Dart audio track entity.
class Track {
  const Track({
    required this.id,
    required this.uri,
    required this.title,
    required this.artist,
    required this.album,
    required this.duration,
    required this.sampleRateHz,
    required this.bitDepth,
    required this.channels,
    required this.codec,
  });

  final int id;
  final String uri;
  final String title;
  final String artist;
  final String album;
  final Duration duration;
  final int sampleRateHz;
  final int bitDepth;
  final int channels;
  final String codec;
}
