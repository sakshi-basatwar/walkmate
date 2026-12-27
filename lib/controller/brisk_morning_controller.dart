import 'package:flutter/material.dart';

class BriskMorningController extends ChangeNotifier {
  String name;
  int age;
  double weight;
  double height;

  double calories = 0;
  int steps = 0;
  double hours = 0;

  BriskMorningController({
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  }) {
    calculateValues();
  }

  void calculateValues() {
    if (age < 20) {
      calories = 1800;
      steps = 4000;
      hours = 1.5;
    } else if (age >= 20 && age <= 35) {
      calories = 2200;
      steps = 7000;
      hours = 2;
    } else if (age > 35 && age <= 50) {
      calories = 2000;
      steps = 6000;
      hours = 1.8;
    } else {
      calories = 1500;
      steps = 3000;
      hours = 1;
    }

    if (height > 170) {
      calories += 50;
      steps += 500;
    }
    if (weight > 80) {
      calories -= 50;
      steps -= 300;
    }

    notifyListeners();
  }
}