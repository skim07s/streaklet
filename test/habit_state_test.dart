import 'package:flutter_test/flutter_test.dart';
import 'package:streaklet/services/streak.dart';

void main() {
  // Lightweight smoke test that doesn't touch sqflite (which requires a
  // platform binding to initialize). Streak math is the most important
  // pure logic to keep regression-tested; the repository is exercised
  // manually on device.
  test('streak math integration', () {
    final today = DateTime(2026, 2, 20);
    final done = <String>{
      '2026-02-15',
      '2026-02-16',
      '2026-02-17',
      '2026-02-18',
      '2026-02-19',
    };
    expect(currentStreak(done, today), 5);
    expect(longestStreak(done), 5);
  });
}
