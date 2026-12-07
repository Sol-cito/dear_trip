class OpeningCountdown {
  OpeningCountdown(DateTime nowUtc, DateTime opensAtUtc)
    : totalSeconds = _secondsUntil(nowUtc, opensAtUtc);

  final int totalSeconds;
  int get hours => totalSeconds ~/ 3600;
  int get minutes => (totalSeconds ~/ 60) % 60;
  int get seconds => totalSeconds % 60;
  bool get isOpen => totalSeconds == 0;

  static int _secondsUntil(DateTime nowUtc, DateTime opensAtUtc) {
    final microseconds = opensAtUtc.difference(nowUtc).inMicroseconds;
    if (microseconds <= 0) return 0;
    // Keep one second visible until the actual opening instant.
    return (microseconds + Duration.microsecondsPerSecond - 1) ~/
        Duration.microsecondsPerSecond;
  }
}
