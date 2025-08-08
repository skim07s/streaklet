class Habit {
  final int? id;
  final String name;
  final DateTime created;
  final int colorValue;

  const Habit({
    this.id,
    required this.name,
    required this.created,
    this.colorValue = 0xFF26A69A,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'created': created.toIso8601String(),
        'color': colorValue,
      };

  static Habit fromMap(Map<String, Object?> m) => Habit(
        id: m['id'] as int?,
        name: m['name'] as String,
        created: DateTime.parse(m['created'] as String),
        colorValue: m['color'] as int? ?? 0xFF26A69A,
      );

  Habit copyWith({int? id, String? name, DateTime? created, int? colorValue}) =>
      Habit(
        id: id ?? this.id,
        name: name ?? this.name,
        created: created ?? this.created,
        colorValue: colorValue ?? this.colorValue,
      );
}
