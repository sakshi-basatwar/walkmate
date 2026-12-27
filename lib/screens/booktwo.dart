import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';

class Book2Screen extends StatelessWidget {
  const Book2Screen({super.key});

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
            // Icon + Title
            Row(
              children: const [
                Icon(Icons.menu_book, color: AppColor.tenth, size: 40),
                SizedBox(width: 8),
                Text(
                  "Casual Walk Book",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColor.tenth,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Introduction
            const Text(
              "🌿 Casual Walk: ",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "A casual walk is a form of light, unstructured physical activity that involves walking at a comfortable, relaxed pace. "
              "Unlike brisk walking or power walking, a casual walk isn't focused on speed or intensity. Instead, it emphasizes ease, enjoyment, and presence in the moment. "
              "It can be done at any time of day, with no special equipment or training, and in almost any setting—around your neighborhood, through a park, at the beach, or even during a lunch break at work.",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "🌿 What Is Brisk Walking?",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "Casual walking typically involves:",
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 4),
            const Text(
              "Casual walking means walking at a faster pace than a casual stroll, typically at 3 to 4.5 miles per hour (4.8 to 7.2 km/h)."
              "You should be able to talk but not sing while brisk walking. "
              "It raises your heart rate and increases circulation, making it a form of moderate-intensity aerobic exercise."
              "Upright posture, engaged core, and relaxed shoulders\n"
              "\nUnlike running, both feet are never off the ground at the same time, reducing joint impact.",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "⚙️ Working Advantages of Casual Walking",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "1. Boosts Cardiovascular Health Improves heart and lung function. Lowers blood pressure, reduces bad cholesterol (LDL), and increases good cholesterol (HDL).Reduces the risk of heart disease and stroke.\n"
              "2. Enhances Muscular Strength and Endurance Tones leg muscles, glutes, and even the core. Strengthens bones and improves joint flexibility, especially in knees and hips.\n"
              "3. Aids Weight Management Burns calories effectively. Boosts metabolism and helps in maintaining a healthy body weight. Supports fat loss, particularly when combined with a healthy diet."
              "4. Improves Blood Sugar Control Helps regulate insulin and blood sugar levels.Recommended for people with type 2 diabetes or those at risk.\n"
              "5. Promotes Digestive Health Enhances gut mobility and supports regular bowel movements. Helps in reducing bloating and improving digestion.\n"
              "6. Increases Stamina – Enhances endurance and energy levels\n"
              "7. Regulates Blood Sugar – Supports metabolic health\n"
              "8. Accessible – Requires no equipment and can be done anywhere",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "🧠 Mental and Cognitive Benefits",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• 1. Reduces Stress and Anxiety Releases endorphins (feel-good hormones). Reduces cortisol (stress hormone) levels.\n"
              "• 2. Boosts Mood and Fights Depression Acts as a natural antidepressant. Improves overall mental well-being.\n"
              "• 3. Enhances Cognitive Function Improves memory, focus, and decision-making. May reduce the risk of cognitive decline and Alzheimer’s disease.\n\n"
              "• 4. Better Sleep Quality Helps regulate sleep-wake cycles. Reduces insomnia symptoms when done regularly, especially in the morning or early evening..",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "🔄 Functional Benefits for Daily Life",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• 1. Improves Posture and Balance Engages core muscles, encouraging upright posture. Reduces the risk of falls, especially in older adults.\n"
              "• 2. Increases Energy and Reduces Fatigue Improves oxygen circulation, resulting in higher energy levels. Reduces daytime sluggishness and improves alertness.\n"
              "• 3. Builds a Healthy Routine Easy to incorporate into daily life (commute, lunch break, etc.). Requires no special equipment or gym membership.\n"
              "• 4. Better Sleep Quality Helps regulate sleep-wake cycles. Reduces insomnia symptoms when done regularly, especially in the morning or early evening.\n"
              "• Helps form long-term healthy habits",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const Text(
              "🕒 How Much Is Recommended?",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "According to the World Health Organization (WHO) and CDC:\n"
              "At least 150 minutes of moderate-intensity aerobic activity (like brisk walking) per week.\n"
              "That’s just 30 minutes a day for 5 days a week.\n",

              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const Text(
              "💡 Tips for Effective Casual Walking",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "Warm up for 5 minutes with a slow pace.\n"
              "Use proper posture: head up, shoulders relaxed, arms swinging.\n"
              "Wear supportive shoes.\n"
              "Use a fitness tracker or app to monitor pace, steps, and progress.\n"
              "Stay hydrated.\n",

              style: TextStyle(fontSize: 14, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
