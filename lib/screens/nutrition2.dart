import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/controller/nutrition2_controller.dart';
import 'package:walkmate/screens/nutrition3.dart';

class AchieveGoalTimePage extends StatelessWidget {
  const AchieveGoalTimePage({
    super.key,
    required this.height,
    required this.weight,
    required this.name,
    required this.age,
  });

  final double height;
  final double weight;
  final String name;
  final int age;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AchieveGoalTimeController(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Consumer<AchieveGoalTimeController>(
              builder: (context, controller, _) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  const Icon(Icons.star, size: 48, color: Colors.amber),
                  const SizedBox(height: 10),
                  const Text(
                    "When would you like to achieve your goal ?",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  ...controller.options.map((opt) {
                    bool isSelected = controller.isSelected(opt["text"]);
                    return GestureDetector(
                      onTap: () => controller.selectTime(opt["text"]),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(
                          vertical: 16,
                          horizontal: 14,
                        ),
                        decoration: BoxDecoration(
                          color: opt["color"],
                          borderRadius: BorderRadius.circular(12),
                          border: isSelected
                              ? Border.all(color: AppColor.fourt, width: 2)
                              : null,
                        ),
                        child: Row(
                          children: [
                            Icon(opt["icon"], color: AppColor.second),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                opt["text"],
                                style: const TextStyle(fontSize: 18),
                              ),
                            ),
                            Text(
                              opt["sub"],
                              style: const TextStyle(
                                fontSize: 14,
                                color: AppColor.second,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),

                  const Spacer(),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.fourt,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 40,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const NutritionCourseIntroPage(),
                          ),
                        );
                      },
                      child: const Text(
                        "Next",
                        style: TextStyle(fontSize: 16, color: AppColor.third),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
