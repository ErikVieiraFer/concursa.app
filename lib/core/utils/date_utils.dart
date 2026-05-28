class AppDateUtils {
  static bool isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  static int daysUntil(DateTime target) {
    final now = DateTime.now();
    final diff = target.difference(DateTime(now.year, now.month, now.day));
    return diff.inDays.clamp(0, 9999);
  }

  static String formatDuration(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    return '${m}min ${s}s';
  }
}
