import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CasualProfileController extends ChangeNotifier {
  String name = "";
  int age = 0;
  int calories = 0;
  int steps = 0;
  int hours = 0;

  final double weight;
  final double height;

  CasualProfileController({
    required this.weight,
    required this.height,
  }) {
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
    calories = (3.5 * weight * 1.036).round() * 6; // for 6h walk
    steps = 6000;
    hours = 6;
    notifyListeners();
  }
}