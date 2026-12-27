import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PowerProfileController extends ChangeNotifier {
  String name = "Guest";
  int age = 0;
  int calories = 0;
  int steps = 0;
  int hours = 0;
  double weight;
  double height;

  PowerProfileController({required this.weight, required this.height}) {
    _loadUserData();
    _calculateGoals();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    name = prefs.getString('name') ?? "Guest";
    age = prefs.getInt('age') ?? 0;
    notifyListeners();
  }

  void _calculateGoals() {
    // Calories burned per hour (brisk walk) ~ 3.5 * weight in kg
    calories = (3.5 * weight * 1.036).round() * 6; // for 6h walk
    steps = 6000; // default target steps
    hours = 6;    // default target hours
    notifyListeners();
  }
}