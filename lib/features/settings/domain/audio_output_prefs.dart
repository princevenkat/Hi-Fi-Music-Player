/// Pure Dart audio output preferences.
class AudioOutputPrefs {
  const AudioOutputPrefs({
    required this.preferExclusiveMode,
    required this.replayGainEnabled,
  });

  final bool preferExclusiveMode;
  final bool replayGainEnabled;
}
