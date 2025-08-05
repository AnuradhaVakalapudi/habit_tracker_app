import 'package:flutter/material.dart';
import 'package:habit_tracker_app/providers/auth_provider.dart';
import 'package:habit_tracker_app/providers/habbit_provider.dart';
import 'package:habit_tracker_app/storage/habit_storage.dart';
import 'package:provider/provider.dart';

class HabbitScreen extends StatefulWidget {
  const HabbitScreen({super.key});

  @override
  State<HabbitScreen> createState() => _HabbitScreenState();
}

class _HabbitScreenState extends State<HabbitScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final provider = Provider.of<HabbitProvider>(context, listen: false);
      provider.loadHabits();
      await provider.performDailyResetIfNeeded();
      provider.loadHabits();
    });
  }

  @override
  Widget build(BuildContext context) {
    final habitProvider = context.watch<HabbitProvider>();
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('Your Habbits'),
        actions: [
          IconButton(
            onPressed: () async {
              final progress = await HabitStorage.getDailyProgress();
              Navigator.pushNamed(context, '/history', arguments: progress);
            },
            icon: Icon(Icons.history),
            tooltip: 'View History',
          ),
          IconButton(
            onPressed: () {
              Provider.of<AuthProvider>(context, listen: false).logout();
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil('/', (route) => false);
            },
            icon: Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: habitProvider.habits.length,
        itemBuilder: (context, index) {
          final habit = habitProvider.habits[index];
          return ListTile(
            title: Text(habit.name),
            subtitle: Text(habit.description),
            leading: Checkbox(
              value: habit.isDone,
              onChanged: (value) {
                habitProvider.toggleHabitStatus(habit.id);
              },
            ),
            trailing: IconButton(
              onPressed: () => habitProvider.deleteHabit(habit.id),
              icon: Icon(Icons.delete),
            ),
            tileColor: habit.isDone ? Colors.green : Colors.white,
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add_habit'),
        child: Icon(Icons.add),
      ),
    );
  }
}
