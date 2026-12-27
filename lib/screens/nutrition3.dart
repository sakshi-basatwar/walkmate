import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/nutrition4.dart';

class NutritionCourseIntroPage extends StatelessWidget {
  const NutritionCourseIntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFB6B6), // light pink background
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Expanded(
                child: Column(
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: const [
                        Icon(Icons.apple, size: 28, color: AppColor.fourt),
                        Icon(
                          Icons.local_pizza,
                          size: 28,
                          color: AppColor.eleven,
                        ),
                        Icon(Icons.restaurant, size: 28, color: AppColor.tenth),
                        Icon(Icons.set_meal, size: 28, color: Colors.purple),
                      ],
                    ),
                    const SizedBox(height: 20),

                    const SizedBox(height: 20),
                    RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColor.second,
                        ),
                        children: [
                          TextSpan(
                            text: "your ",
                            style: TextStyle(color: AppColor.fourt),
                          ),
                          TextSpan(text: "meal\n"),
                          TextSpan(text: "Nutrition Course"),
                        ],
                      ),
                    ),
                    const SizedBox(height: 70),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        FeatureItem(
                          text: "Personalised meal plan crafted for you",
                        ),
                        FeatureItem(
                          text:
                              "Expert support from our dedicated nutritionist",
                        ),
                        FeatureItem(text: "Chat anytime or book a call easily"),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.fourt,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const NutritionMealPlanPage(),
                      ),
                    );
                  },
                  child: const Text(
                    "Start your journey",
                    style: TextStyle(fontSize: 18, color: AppColor.third),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FeatureItem extends StatelessWidget {
  final String text;
  const FeatureItem({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: AppColor.fourt, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15, color: AppColor.second),
            ),
          ),
        ],
      ),
    );
  }
}
