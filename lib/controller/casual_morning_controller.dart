import 'package:flutter/material.dart';

class CasualMorningController extends ChangeNotifier {
  final String name;
  final int age;
  final double weight;
  final double height;

  CasualMorningController({
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });

  late double calories;
  late int steps;
  late double hours;

  void calculateValues() {
    double cals = 0;
    int stepCount = 0;
    double hrs = 0;

    if (age < 20) {
      cals = 1800;
      stepCount = 4000;
      hrs = 1.5;
    } else if (age >= 20 && age <= 35) {
      cals = 2200;
      stepCount = 7000;
      hrs = 2;
    } else if (age > 35 && age <= 50) {
      cals = 2000;
      stepCount = 6000;
      hrs = 1.8;
    } else {
      cals = 1500;
      stepCount = 3000;
      hrs = 1;
    }

    if (height > 170) {
      cals += 50;
      stepCount += 500;
    }
    if (weight > 80) {
      cals -= 50;
      stepCount -= 300;
    }

    calories = cals;
    steps = stepCount;
    hours = hrs;

    notifyListeners(); // Update UI
  }
}