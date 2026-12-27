import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';

class Book3Screen extends StatelessWidget {
  const Book3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.third,
      appBar: AppBar(
        backgroundColor: AppColor.third,
        elevation: 0,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Icon(Icons.arrow_back, color: AppColor.second),
        ),
        title: const Text("Book", style: TextStyle(color: AppColor.second)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: const [
                Icon(Icons.menu_book, color: Colors.purple, size: 40),
                SizedBox(width: 8),
                Text(
                  "Power Walk Book",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            const Text(
              "Power Walking: An Introduction",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "Power walking (also called brisk walking or speed walking) is a form of aerobic exercise "
              "that involves walking at a faster pace than normal while maintaining proper posture "
              "and technique. It's a simple yet effective workout that suits people of all ages and fitness levels.",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "Description of Power Walking",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "Power walking typically involves:",
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 4),
            const Text(
              "• A pace of 4 to 5.5 mph (6.4 to 8.9 km/h)\n"
              "• Arm movements bent at 90 degrees, swinging in rhythm with your stride\n"
              "• Heel-to-toe motion with each step\n"
              "• Upright posture, engaged core, and relaxed shoulders\n"
              "\nUnlike running, both feet are never off the ground at the same time, reducing joint impact.",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "Benefits of Power Walking",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "1. Cardiovascular Health – Strengthens the heart, reduces blood pressure\n"
              "2. Weight Management – Burns calories effectively\n"
              "3. Muscle Toning – Engages legs, core, and arms\n"
              "4. Low-Impact – Safer for joints than running\n"
              "5. Improves Mood – Boosts endorphins, reduces stress\n"
              "6. Increases Stamina – Enhances endurance and energy levels\n"
              "7. Regulates Blood Sugar – Supports metabolic health\n"
              "8. Accessible – Requires no equipment and can be done anywhere",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "Working Time for Power Walking",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• Beginners: Start with 20–30 minutes, 3–4 days a week\n"
              "• Intermediate: Increase to 45 minutes, 5 days a week\n"
              "• Advanced: Aim for 60 minutes daily or include intervals\n\n"
              "Best results come from consistency. Walking in the morning, during lunch breaks, or after dinner are popular options.",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "Advantages of Power Walking",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• No cost or special equipment needed\n"
              "• Can be done indoors or outdoors\n"
              "• Easy to combine with social time or listening to music/podcasts\n"
              "• Suitable for all fitness levels\n"
              "• Helps form long-term healthy habits",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
