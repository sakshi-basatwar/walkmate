import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Central store for the logged-in user's data.
/// Widgets that need name/age/weight/height read from here instead of
/// receiving them through every constructor.
class UserProvider extends ChangeNotifier {
  String name   = '';
  int    age    = 0;
  double weight = 0;
  double height = 0;

  // ── Gamification ──────────────────────────────────────────────────────────
  int streak = 0;
  int xp     = 0;

  /// Load everything from SharedPreferences.
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    name   = prefs.getString('name')    ?? '';
    age    = prefs.getInt('age')        ?? 0;
    weight = prefs.getDouble('weight')  ?? 0.0;
    height = prefs.getDouble('height')  ?? 0.0;
    streak = prefs.getInt('streak')     ?? 0;
    xp     = prefs.getInt('xp')         ?? 0;
    notifyListeners();
  }

  /// Persist profile edits.
  Future<void> save({
    required String name,
    required int age,
    required double weight,
    required double height,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    this.name   = name;
    this.age    = age;
    this.weight = weight;
    this.height = height;
    await prefs.setString('name',   name);
    await prefs.setInt('age',       age);
    await prefs.setDouble('weight', weight);
    await prefs.setDouble('height', height);
    notifyListeners();
  }

  /// Add XP and optionally increment streak.
  Future<void> addXp(int points, {bool incrementStreak = false}) async {
    final prefs = await SharedPreferences.getInstance();
    xp += points;
    if (incrementStreak) streak++;
    await prefs.setInt('xp',     xp);
    await prefs.setInt('streak', streak);
    notifyListeners();
  }

  /// Clear everything (logout).
  Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    name = ''; age = 0; weight = 0; height = 0; streak = 0; xp = 0;
    notifyListeners();
  }
}
