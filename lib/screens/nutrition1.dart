import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/controller/nutrition1_controller.dart';

class NutritionPlanPage extends StatelessWidget {
  final String name;
  final int age;
  final double weight;
  final double height;

  const NutritionPlanPage({
    super.key,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => NutritionPlanController(
        name: name,
        age: age,
        weight: weight,
        height: height,
      ),
      child: Consumer<NutritionPlanController>(
        builder: (context, controller, _) {
          return Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => controller.goBack(context),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: const [
                        CircleAvatar(
                          backgroundColor: AppColor.eleven,
                          radius: 24,
                          child: Icon(Icons.adjust, color: AppColor.third),
                        ),
                        SizedBox(width: 10),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "What is your fitness Goal ?",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColor.eight,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: const [
                          Expanded(
                            child: Text(
                              "Based on your Details we recommend the following goals for you:",
                              style: TextStyle(fontSize: 14),
                            ),
                          ),
                          Icon(Icons.edit, size: 20),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...controller.goals.map((goal) {
                      bool isSelected = controller.selectedGoal == goal["text"];
                      return GestureDetector(
                        onTap: () => controller.selectGoal(goal["text"]),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: goal["color"],
                            borderRadius: BorderRadius.circular(12),
                            border: isSelected
                                ? Border.all(color: AppColor.fourt, width: 2)
                                : null,
                          ),
                          child: Row(
                            children: [
                              Icon(goal["icon"], color: AppColor.second),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  goal["text"],
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                              if (isSelected)
                                const Icon(Icons.check, color: AppColor.fourt),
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
                        onPressed: () => controller.proceedToNext(context),
                        child: const Icon(Icons.arrow_right_alt, size: 28),
                      ),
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
}
