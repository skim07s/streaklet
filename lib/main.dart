import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/habit_repository.dart';
import 'state/habit_state.dart';
import 'ui/home_page.dart';

void main() {
  runApp(const StreakletApp());
}

class StreakletApp extends StatelessWidget {
  const StreakletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HabitState(HabitRepository()),
      child: MaterialApp(
        title: 'streaklet',
        theme: ThemeData(
          colorSchemeSeed: Colors.teal,
          useMaterial3: true,
          brightness: Brightness.light,
        ),
        darkTheme: ThemeData(
          colorSchemeSeed: Colors.teal,
          useMaterial3: true,
          brightness: Brightness.dark,
        ),
        themeMode: ThemeMode.system,
        home: const HomePage(),
      ),
    );
  }
}
