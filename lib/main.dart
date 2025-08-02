import 'package:flutter/material.dart';

void main() {
  runApp(const StreakletApp());
}

class StreakletApp extends StatelessWidget {
  const StreakletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'streaklet',
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),
      home: const Scaffold(
        body: Center(child: Text('streaklet')),
      ),
    );
  }
}
