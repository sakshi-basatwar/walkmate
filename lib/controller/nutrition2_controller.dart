import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';

class AchieveGoalTimeController extends ChangeNotifier {
  String selectedTime = "7 days";

  final List<Map<String, dynamic>> options = [
    {"icon": Icons.directions_car, "text": "7 days", "sub": "Easy", "color": AppColor.tenth},
    {"icon": Icons.flight, "text": "2 Weeks", "sub": "Medium", "color": AppColor.sixth},
    {"icon": Icons.rocket_launch, "text": "1 Month", "sub": "Hard", "color": AppColor.fourt},
  ];

  void selectTime(String time) {
    selectedTime = time;
    notifyListeners(); // updates the UI
  }

  bool isSelected(String time) {
    return selectedTime == time;
  }
}