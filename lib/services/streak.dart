import 'package:intl/intl.dart';

/// Current streak ending at [today], with a one-day grace period so users
/// who haven't marked today yet still see yesterday's count. [done] is a
/// set of YYYY-MM-DD strings.
int currentStreak(Set<String> done, DateTime today) {
  if (done.isEmpty) return 0;
  final fmt = DateFormat('yyyy-MM-dd');
  var cur = DateTime(today.year, today.month, today.day);
  if (!done.contains(fmt.format(cur))) {
    cur = cur.subtract(const Duration(days: 1));
    if (!done.contains(fmt.format(cur))) return 0;
  }
  var n = 0;
  while (done.contains(fmt.format(cur))) {
    n++;
    cur = cur.subtract(const Duration(days: 1));
  }
  return n;
}

/// Longest run of consecutive done days, ever.
int longestStreak(Set<String> done) {
  if (done.isEmpty) return 0;
  final sorted = done.toList()..sort();
  final fmt = DateFormat('yyyy-MM-dd');
  var best = 1;
  var run = 1;
  for (var i = 1; i < sorted.length; i++) {
    final prev = fmt.parse(sorted[i - 1]);
    final cur = fmt.parse(sorted[i]);
    if (cur.difference(prev).inDays == 1) {
      run++;
      if (run > best) best = run;
    } else {
      run = 1;
    }
  }
  return best;
}
