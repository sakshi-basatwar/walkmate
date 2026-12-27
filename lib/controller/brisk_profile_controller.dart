import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BriskProfileController extends ChangeNotifier {
  String name = "Guest";
  int age = 0;
  int calories = 0;
  int steps = 6000;
  int hours = 6;

  final double weight;
  final double height;

  BriskProfileController({required this.weight, required this.height}) {
    _loadUserData();
    _calculateGoals();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    name = prefs.getString('name') ?? 'Guest';
    age = prefs.getInt('age') ?? 0;
    notifyListeners();
  }

  void _calculateGoals() {
    // Calories burned per hour (brisk walk) ~ 3.5 * weight * 1.036
    calories = (3.5 * weight * 1.036).round() * hours;
    steps = 6000; // default
    hours = 6; // default
    notifyListeners();
  }
}