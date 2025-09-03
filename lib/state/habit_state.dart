import 'package:flutter/foundation.dart';

import '../data/habit_repository.dart';
import '../models/habit.dart';
import '../services/date_helper.dart';

class HabitState extends ChangeNotifier {
  HabitState(this._repo);

  final HabitRepository _repo;

  List<Habit> _habits = [];
  Map<int, Set<String>> _days = {};

  List<Habit> get habits => List.unmodifiable(_habits);

  Set<String> daysFor(int habitId) => _days[habitId] ?? const {};

  Future<void> load() async {
    _habits = await _repo.all();
    _days = {};
    for (final h in _habits) {
      if (h.id != null) {
        _days[h.id!] = (await _repo.daysFor(h.id!)).toSet();
      }
    }
    notifyListeners();
  }

  Future<void> addHabit(String name) async {
    final h = await _repo.insert(Habit(
      name: name,
      created: DateTime.now(),
    ));
    _habits = [..._habits, h];
    if (h.id != null) {
      _days[h.id!] = <String>{};
    }
    notifyListeners();
  }

  Future<void> removeHabit(int id) async {
    await _repo.delete(id);
    _habits = _habits.where((h) => h.id != id).toList();
    _days.remove(id);
    notifyListeners();
  }

  Future<void> toggleToday(int habitId) async {
    final day = today();
    final added = await _repo.toggle(habitId, day);
    final set = (_days[habitId] ?? <String>{}).toSet();
    if (added) {
      set.add(day);
    } else {
      set.remove(day);
    }
    _days[habitId] = set;
    notifyListeners();
  }
}
