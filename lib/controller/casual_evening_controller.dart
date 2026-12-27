import 'package:flutter/material.dart';

class CasualEveningController extends ChangeNotifier {
  final String name;
  final int age;
  final double weight;
  final double height;

  CasualEveningController({
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });

  late double calories;
  late int steps;
  late double hours;

  void calculateValues() {
    double cal = 0;
    int stp = 0;
    double hr = 0;

    if (age < 20) {
      cal = 1500;
      stp = 3000;
      hr = 1;
    } else if (age >= 20 && age <= 35) {
      cal = 2200;
      stp = 7000;
      hr = 2;
    } else if (age > 35 && age <= 50) {
      cal = 2500;
      stp = 5000;
      hr = 1.3;
    } else {
      cal = 1200;
      stp = 2000;
      hr = 1.5;
    }

    if (height > 170) {
      cal += 50;
      stp += 500;
    }
    if (weight > 80) {
      cal -= 50;
      stp -= 300;
    }

    calories = cal;
    steps = stp;
    hours = hr;

    notifyListeners();
  }
}