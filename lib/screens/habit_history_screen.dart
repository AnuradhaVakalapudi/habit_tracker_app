import 'package:flutter/material.dart';

class HabitHistoryScreen extends StatelessWidget {
  const HabitHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, List<String>>;
    final sortedKeys = args.keys.toList()..sort((a, b) => b.compareTo(a));

    // Filter only last 7 days
    final recentKeys = sortedKeys.take(7).toList();

    return Scaffold(
      appBar: AppBar(title: Text("Habit History (Last 7 Days)")),
      body: ListView.builder(
        itemCount: recentKeys.length,
        itemBuilder: (context, index) {
          final date = recentKeys[index];
          final habits = args[date]!;
          return ExpansionTile(
            title: Text(date),
            children: habits.map((h) => ListTile(title: Text(h))).toList(),
          );
        },
      ),
    );
  }
}
