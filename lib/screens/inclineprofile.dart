import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/tabs.dart';

class InclineProfile extends StatefulWidget {
  final double weight;
  final double height;

  const InclineProfile({
    super.key,
    required this.weight,
    required this.height,
    required String name,
    required int age,
  });

  @override
  State<InclineProfile> createState() => _InclineProfileState();
}

class _InclineProfileState extends State<InclineProfile> {
  String name = "";
  int age = 0;
  int calories = 0;
  int steps = 0;
  int hours = 0;

  @override
  void initState() {
    super.initState();
    _loadUserData();
    _calculateGoals();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('name') ?? 'Guest';
      age = prefs.getInt('age') ?? 0;
    });
  }

  void _calculateGoals() {
    calories = (3.5 * widget.weight * 1.036).round() * 6;
    steps = 6000;
    hours = 6;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFAF5),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Tabs(
                            name: name,
                            age: age,
                            weight: widget.weight,
                            height: widget.height,
                          ),
                        ),
                      );
                    },
                    child: const Icon(
                      Icons.arrow_back,
                      color: AppColor.second,
                      size: 28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Profile",
                  style: TextStyle(fontSize: 18, color: AppColor.eight),
                ),
              ),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  name,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "$age years old",
                  style: const TextStyle(fontSize: 16, color: AppColor.fourt),
                ),
              ),
              const SizedBox(height: 15),

              Center(
                child: Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColor.fourt, width: 2),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/profile.jpg', // Replace with your avatar image asset
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                "Daily Goals",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 15),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: AppColor.fourt,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.local_fire_department,
                          color: AppColor.third,
                        ),
                        SizedBox(width: 8),
                        Text(
                          "Calories",
                          style: TextStyle(color: AppColor.third, fontSize: 18),
                        ),
                      ],
                    ),
                    Text(
                      calories.toString(),
                      style: const TextStyle(
                        color: AppColor.third,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: Colors.lightBlue,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.directions_walk, color: AppColor.third),
                        SizedBox(width: 8),
                        Text(
                          "Steps",
                          style: TextStyle(color: AppColor.third, fontSize: 18),
                        ),
                      ],
                    ),
                    Text(
                      steps.toString(),
                      style: const TextStyle(
                        color: AppColor.third,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: AppColor.tweleve,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.access_time, color: AppColor.third),
                        SizedBox(width: 8),
                        Text(
                          "Hours",
                          style: TextStyle(color: AppColor.third, fontSize: 18),
                        ),
                      ],
                    ),
                    Text(
                      "${hours} h",
                      style: const TextStyle(
                        color: AppColor.third,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
