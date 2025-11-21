import 'package:flutter_test/flutter_test.dart';
import 'package:streaklet/services/date_helper.dart';

void main() {
  test('lastNDays returns 7 ascending day strings', () {
    final days = lastNDays(7, end: DateTime(2025, 11, 7));
    expect(days.length, 7);
    expect(days.first.compareTo(days.last) < 0, isTrue);
    expect(days.last, '2025-11-07');
  });

  test('dayString uses YYYY-MM-DD', () {
    final s = dayString(DateTime(2025, 1, 9, 23, 30));
    expect(s, '2025-01-09');
  });
}
