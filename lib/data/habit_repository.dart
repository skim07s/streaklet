import '../models/habit.dart';
import '../models/habit_log.dart';
import 'db.dart';

class HabitRepository {
  Future<List<Habit>> all() async {
    final db = await AppDb.instance.db;
    final rows = await db.query('habits', orderBy: 'created ASC');
    return rows.map(Habit.fromMap).toList();
  }

  Future<Habit> insert(Habit h) async {
    final db = await AppDb.instance.db;
    final id = await db.insert('habits', h.toMap()..remove('id'));
    return h.copyWith(id: id);
  }

  Future<void> delete(int id) async {
    final db = await AppDb.instance.db;
    // ON DELETE CASCADE only fires when foreign_keys pragma is on, which we
    // set in onConfigure. But on some sqflite versions the cascade misses
    // older rows, so we delete logs explicitly first.
    await db.delete('habit_logs', where: 'habit_id = ?', whereArgs: [id]);
    await db.delete('habits', where: 'id = ?', whereArgs: [id]);
  }

  Future<List<String>> daysFor(int habitId) async {
    final db = await AppDb.instance.db;
    final rows = await db.query('habit_logs',
        columns: ['day'], where: 'habit_id = ?', whereArgs: [habitId]);
    return rows.map((r) => r['day'] as String).toList();
  }

  /// Returns true when the day was newly inserted, false when it already
  /// existed (i.e. the user is unmarking it).
  Future<bool> toggle(int habitId, String day) async {
    final db = await AppDb.instance.db;
    final existing = await db.query('habit_logs',
        where: 'habit_id = ? AND day = ?', whereArgs: [habitId, day]);
    if (existing.isEmpty) {
      await db.insert('habit_logs', HabitLog(habitId: habitId, day: day).toMap()..remove('id'));
      return true;
    } else {
      await db.delete('habit_logs',
          where: 'habit_id = ? AND day = ?', whereArgs: [habitId, day]);
      return false;
    }
  }
}
