import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../services/date_helper.dart';
import '../state/habit_state.dart';
import 'add_habit_sheet.dart';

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

  @override
  Widget build(BuildContext context) {
    final state = context.watch<HabitState>();
    final t = today();

    return Scaffold(
      appBar: AppBar(title: const Text('streaklet')),
      body: state.habits.isEmpty
          ? const Center(child: Text('add your first habit  →'))
          : ListView.builder(
              itemCount: state.habits.length,
              itemBuilder: (ctx, i) {
                final h = state.habits[i];
                final done = h.id != null && state.daysFor(h.id!).contains(t);
                return ListTile(
                  leading: Icon(
                    done ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: done ? Color(h.colorValue) : Colors.grey,
                  ),
                  title: Text(h.name),
                  subtitle: Text(
                    h.id == null ? '' : '${state.daysFor(h.id!).length} day(s)',
                  ),
                  onTap: () {
                    if (h.id != null) {
                      context.read<HabitState>().toggleToday(h.id!);
                    }
                  },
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
