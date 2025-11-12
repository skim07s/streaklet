import 'package:flutter_test/flutter_test.dart';
import 'package:streaklet/services/streak.dart';

void main() {
  test('current streak: today marked', () {
    final today = DateTime(2025, 10, 6);
    final done = {'2025-10-04', '2025-10-05', '2025-10-06'};
    expect(currentStreak(done, today), 3);
  });

  test('current streak: yesterday-only grace day', () {
    final today = DateTime(2025, 10, 6);
    final done = {'2025-10-04', '2025-10-05'};
    expect(currentStreak(done, today), 2);
  });

  test('current streak resets after 2 misses', () {
    final today = DateTime(2025, 10, 6);
    final done = {'2025-10-04'};
    expect(currentStreak(done, today), 0);
  });

  test('longest streak picks best run', () {
    final done = {
      '2025-10-01',
      '2025-10-02',
      '2025-10-03',
      '2025-10-04',
      '2025-10-08',
      '2025-10-10',
      '2025-10-11',
    };
    expect(longestStreak(done), 4);
  });

  test('empty streaks are zero', () {
    expect(currentStreak(const {}, DateTime(2025, 10, 6)), 0);
    expect(longestStreak(const {}), 0);
  });
}
