import 'package:intl/intl.dart';

/// Day strings are always YYYY-MM-DD in the user's local timezone, so a
/// late-night `done` doesn't get filed under the next UTC day.
String dayString(DateTime d) {
  final local = d.toLocal();
  return DateFormat('yyyy-MM-dd').format(local);
}

String today() => dayString(DateTime.now());

/// Returns the last [n] days, oldest first, ending at [end] (inclusive).
List<String> lastNDays(int n, {DateTime? end}) {
  final base = (end ?? DateTime.now()).toLocal();
  return List.generate(n, (i) {
    final d = base.subtract(Duration(days: n - 1 - i));
    return dayString(d);
  });
}
