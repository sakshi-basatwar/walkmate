import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/nutrition2.dart';
import 'package:walkmate/screens/tabs.dart';

class NutritionPlanController extends ChangeNotifier {
  final String name;
  final int age;
  final double weight;
  final double height;

  NutritionPlanController({
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });

  String selectedGoal = "Weight Loss";

  final List<Map<String, dynamic>> goals = [
    {"icon": Icons.fitness_center, "text": "Weight Loss", "color": AppColor.fourt},
    {"icon": Icons.tag_faces, "text": "Look And feel better", "color": AppColor.sixth},
    {"icon": Icons.favorite, "text": "Increase Lifespan", "color": AppColor.tenth},
    {"icon": Icons.restaurant, "text": "Eat Healthier", "color": AppColor.fifth},
    {"icon": Icons.fitness_center, "text": "Weight Gain", "color": Colors.purpleAccent},
  ];

  void selectGoal(String goal) {
    selectedGoal = goal;
    notifyListeners();
  }

  void goBack(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => Tabs(
          name: name,
          age: age,
          weight: weight,
          height: height,
        ),
      ),
    );
  }

  void proceedToNext(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AchieveGoalTimePage(
          name: name,
          age: age,
          weight: weight,
          height: height,
        ),
      ),
    );
  }
}