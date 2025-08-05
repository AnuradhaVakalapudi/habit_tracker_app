import 'package:flutter/material.dart';
import 'package:habit_tracker_app/models/habbit.dart';
import 'package:habit_tracker_app/storage/habit_storage.dart';

class HabbitProvider extends ChangeNotifier {
  List<Habbit> _habits = [];
  HabbitProvider();
  List<Habbit> get habits => _habits;

  void addHabbit(String name, String description) {
    final id = DateTime.now().microsecondsSinceEpoch;
    habits.add(Habbit(id: id, name: name, description: description));
    HabitStorage.saveHabits(habits);
    notifyListeners();
  }

  void loadHabits() async {
    _habits = await HabitStorage.getHabits();
    notifyListeners();
  }

  void deleteHabit(int id) {
    _habits.removeWhere((habit) => habit.id == id);
    HabitStorage.saveHabits(_habits);
    notifyListeners();
  }

  void toggleHabitStatus(int id) {
    final index = _habits.indexWhere((habit) => habit.id == id);
    _habits[index].isDone = !_habits[index].isDone;
    HabitStorage.saveHabits(_habits);
    _saveDayProgress(DateTime.now());
    notifyListeners();
  }

  Future<void> performDailyResetIfNeeded() async {
    final today = DateTime.now();
    final DateTime? lastReset = await HabitStorage.getLastResetDate();

    if (lastReset == null || !_isSameDay(today, lastReset)) {
      await _saveDayProgress(lastReset);

      for (var habit in _habits) {
        habit.isDone = false;
      }

      await HabitStorage.saveHabits(_habits);
      await HabitStorage.setLastResetDate(today);
    }
  }

  Future<void> _saveDayProgress(DateTime? date) async {
    if (date == null) return;

    final key = "${date.year}-${date.month}-${date.day}";
    final original = await HabitStorage.getDailyProgress();
    final progress = Map<String, List<String>>.from(original);

    final completed = _habits
        .where((h) => h.isDone)
        .map((h) => h.name)
        .toList();
    progress[key] = completed;

    await HabitStorage.saveDailyProgress(progress);
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }
}
