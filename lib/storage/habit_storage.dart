import 'dart:convert';

import 'package:habit_tracker_app/models/habbit.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HabitStorage {
  static const _key = 'habit_data';
  static const String lastResetDateKey = 'last_reset_date';
  static const String progressKey = 'dailyProgress';

  static SharedPreferences? prefs;
  HabitStorage();

  static Future init() async {
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveHabits(List<Habbit> habits) async {
    final habitJson = habits.map((h) => jsonEncode(h.toJson())).toList();
    await prefs?.setStringList(_key, habitJson);
  }

  static Future<List<Habbit>> getHabits() async {
    final habitJson = prefs?.getStringList(_key) ?? [];
    return habitJson.map((h) => Habbit.fromJson(jsonDecode(h))).toList();
  }

  static Future<void> setLastResetDate(DateTime date) async {
    DateTime now = DateTime.now();
    prefs?.setString(lastResetDateKey, now.toIso8601String());
  }

  static Future<DateTime?> getLastResetDate() async {
    final dateStr = prefs?.getString(lastResetDateKey);
    return dateStr != null ? DateTime.tryParse(dateStr) : null;
  }

  static Future<Map<String, List<String>>> getDailyProgress() async {
    final raw = prefs?.getString(progressKey);
    if (raw == null) return {};

    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((key, value) => MapEntry(key, List<String>.from(value)));
  }

  static Future<void> saveDailyProgress(
    Map<String, List<String>> progress,
  ) async {
    final encoded = jsonEncode(progress);
    await prefs?.setString(progressKey, encoded);
  }
}
