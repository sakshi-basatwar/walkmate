import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class PowerEveningController extends ChangeNotifier {
  late VideoPlayerController videoController;
  bool isInitialized = false;

  final String name;
  final int age;
  final double weight;
  final double height;

  PowerEveningController({
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  }) {
    _initVideo();
  }

  Future<void> _initVideo() async {
    videoController = VideoPlayerController.asset('assets/videos/eveningboy.mp4');
    await videoController.initialize();
    videoController.setLooping(true);
    videoController.play();
    isInitialized = true;
    notifyListeners();
  }

  Map<String, dynamic> calculateValues() {
    double calories = 0;
    int steps = 0;
    double hours = 0;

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

    return {"calories": calories, "steps": steps, "hours": hours};
  }

  @override
  void dispose() {
    videoController.dispose();
    super.dispose();
  }
}