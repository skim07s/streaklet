class HabitLog {
  final int? id;
  final int habitId;
  final String day; // YYYY-MM-DD

  const HabitLog({this.id, required this.habitId, required this.day});

  Map<String, Object?> toMap() => {
        'id': id,
        'habit_id': habitId,
        'day': day,
      };

  static HabitLog fromMap(Map<String, Object?> m) => HabitLog(
        id: m['id'] as int?,
        habitId: m['habit_id'] as int,
        day: m['day'] as String,
      );
}
