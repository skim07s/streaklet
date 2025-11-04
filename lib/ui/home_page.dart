import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/habit.dart';
import '../services/date_helper.dart';
import '../services/streak.dart';
import '../state/habit_state.dart';
import 'add_habit_sheet.dart';
import 'week_grid.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<HabitState>().load();
    });
  }

  Future<void> _confirmDelete(Habit h) async {
    if (h.id == null) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('delete "${h.name}"?'),
        content: const Text('This will remove all logged days.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('cancel')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('delete')),
        ],
      ),
    );
    if (ok == true && mounted) {
      context.read<HabitState>().removeHabit(h.id!);
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<HabitState>();
    final t = today();

    return Scaffold(
      appBar: AppBar(title: const Text('streaklet')),
      body: state.habits.isEmpty
          ? const Center(child: Text('add your first habit  →'))
          : ListView.separated(
              itemCount: state.habits.length,
              separatorBuilder: (_, __) => const Divider(height: 0),
              itemBuilder: (ctx, i) {
                final h = state.habits[i];
                final done = h.id != null && state.daysFor(h.id!).contains(t);
                final color = Color(h.colorValue);
                final days = h.id == null ? const <String>{} : state.daysFor(h.id!);
                final s = currentStreak(days, DateTime.now());
                return ListTile(
                  leading: Icon(
                    done ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: done ? color : Colors.grey,
                  ),
                  title: Text(h.name),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        WeekGrid(doneDays: days, color: color),
                        Text('$s d', style: Theme.of(context).textTheme.labelMedium),
                      ],
                    ),
                  ),
                  onTap: () {
                    if (h.id != null) {
                      context.read<HabitState>().toggleToday(h.id!);
                    }
                  },
                  onLongPress: () => _confirmDelete(h),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => const AddHabitSheet(),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}
