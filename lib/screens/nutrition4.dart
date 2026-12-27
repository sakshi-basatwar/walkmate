import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/tabs.dart';

class NutritionMealPlanPage extends StatelessWidget {
  const NutritionMealPlanPage({super.key});

  Widget mealSection(String title, IconData icon, List<String> meals) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColor.third.withOpacity(0.6),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColor.fourt),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppColor.fourt),
              const SizedBox(width: 6),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ...List.generate(meals.length, (index) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 2.0),
              child: Text(
                "${index + 1}. ${meals[index]}",
                style: const TextStyle(fontSize: 15),
              ),
            );
          }),
        ],
      ),
    );
  }

  Future<void> _markCompleted(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('nutrition_completed', true);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) =>
            Tabs(name: "User", age: 25, weight: 60, height: 165),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFB6B6),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 6),
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColor.second,
                    ),
                    children: [
                      TextSpan(
                        text: "Walk ",
                        style: TextStyle(color: AppColor.fourt),
                      ),
                      TextSpan(text: "Mate\n"),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "Get Started with your 7 days nutrition course",
                  style: TextStyle(fontSize: 14),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColor.third.withOpacity(0.8),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    "Custom-Tailored Meal Plan",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ),
                const SizedBox(height: 14),
                mealSection("Breakfast", Icons.free_breakfast, [
                  "Vegetable Upma",
                  "Oats porridge",
                  "Moong Sproutes",
                  "Ragi Pancakes",
                  "Multigrain Toast",
                ]),
                mealSection("Lunch", Icons.lunch_dining, [
                  "Balanced Thali",
                  "Rice Bowl",
                  "Millet Meal [ ragi roti + salad + palak sabji ]",
                  "Khichdi Comfort",
                  "Protein [ Brown rice + rajma ]",
                ]),
                mealSection("Munch", Icons.local_dining, [
                  "Roasted Makhana",
                  "Muesli",
                  "Oat Cookies",
                  "Roasted Black Chana",
                  "Chia Almond Milk",
                ]),
                mealSection("Dinner", Icons.dinner_dining, [
                  "Khichdi Calm",
                  "Idli Ease",
                  "Roti Wrap",
                  "Lentile Bowl",
                  "Curd Rice",
                ]),
                const SizedBox(height: 20),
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
                    onPressed: () => _markCompleted(context),
                    child: const Text(
                      "Finish & Go Home",
                      style: TextStyle(color: AppColor.third),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
