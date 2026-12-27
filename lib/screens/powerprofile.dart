import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/controller/power_profile_controller.dart';
import 'package:walkmate/screens/tabs.dart';

class PowerProfile extends StatelessWidget {
  final double weight;
  final double height;

  const PowerProfile({
    super.key,
    required this.weight,
    required this.height,
    required String name,
    required int age,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PowerProfileController(weight: weight, height: height),
      child: Consumer<PowerProfileController>(
        builder: (context, controller, child) {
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
                                  name: controller.name,
                                  age: controller.age,
                                  weight: weight,
                                  height: height,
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
                        controller.name,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "${controller.age} years old",
                        style: const TextStyle(
                          fontSize: 16,
                          color: AppColor.fourt,
                        ),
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
                            'assets/images/profile.jpg',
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
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 15),

                    _buildGoalCard(
                      icon: Icons.local_fire_department,
                      title: "Calories",
                      value: controller.calories.toString(),
                      color: AppColor.fourt,
                    ),
                    const SizedBox(height: 12),

                    _buildGoalCard(
                      icon: Icons.directions_walk,
                      title: "Steps",
                      value: controller.steps.toString(),
                      color: Colors.lightBlue,
                    ),
                    const SizedBox(height: 12),

                    _buildGoalCard(
                      icon: Icons.access_time,
                      title: "Hours",
                      value: "${controller.hours} h",
                      color: AppColor.tweleve,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGoalCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColor.third),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(color: AppColor.third, fontSize: 18),
              ),
            ],
          ),
          Text(
            value,
            style: const TextStyle(color: AppColor.third, fontSize: 18),
          ),
        ],
      ),
    );
  }
}
