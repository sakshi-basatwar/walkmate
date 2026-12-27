import 'package:flutter/material.dart';

class BriskEveningController extends ChangeNotifier {
  double calories = 0;
  int steps = 0;
  double hours = 0;

  void calculateValues(int age, double weight, double height) {
    if (age < 20) {
      calories = 1500;
      steps = 3000;
      hours = 1;
    } else if (age >= 20 && age <= 35) {
      calories = 2200;
      steps = 7000;
      hours = 2;
    } else if (age > 35 && age <= 50) {
      calories = 2500;
      steps = 5000;
      hours = 1.3;
    } else {
      calories = 1200;
      steps = 2000;
      hours = 1.5;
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