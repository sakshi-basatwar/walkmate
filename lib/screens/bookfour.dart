import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';

class Book4Screen extends StatelessWidget {
  const Book4Screen({super.key});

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
                Icon(Icons.menu_book, color: AppColor.fifth, size: 40),
                SizedBox(width: 8),
                Text(
                  "Incline Walk Book",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColor.fifth,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            const Text(
              "Incline Walking: An Introduction",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "Incline walking—walking on a slope or an inclined surface, such as on a treadmill set at an incline or up a hill—offers a range of physical, cardiovascular, and metabolic benefits."
              " It’s a simple yet highly effective form of low-impact exercise. "
              "Here's a detailed breakdown of its advantages and benefits:",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "‍♂️ 1. Enhanced Calorie Burn",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "Incline walking typically involves:",
              style: TextStyle(fontSize: 14),
            ),
            const SizedBox(height: 4),
            const Text(
              "Incline walking significantly increases the intensity of a walk without requiring a faster pace or higher impact.\n"
              "• How it works: Walking uphill engages more muscle groups and requires more energy than walking on flat ground.\n"
              "• Benefit: You can burn 30–50% more calories than on level terrain at the same speed.\n"
              "• Example: A 150-pound person may burn ~250 calories in 30 minutes on a flat walk vs. ~375 calories on an incline.\n"
              "\nUnlike running, both feet are never off the ground at the same time, reducing joint impact.",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "🦵 2. Strengthens Lower Body  Muscles",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "1. Incline walking targets and tones key muscle groups in the legs and glutes\n"
              "2. Muscles engaged:Glutes (buttocks)Hamstrings (back of thighs)CalvesQuads (front of thighs)\n"
              "3. Benefit: Improves muscle tone, endurance, and strength over time without needing weights.\n"
              "4. Low-Impact – Safer for joints than running\n"
              "5. Improves Mood – Boosts endorphins, reduces stress\n"
              "6. Increases Stamina – Enhances endurance and energy levels\n"
              "7. Regulates Blood Sugar – Supports metabolic health\n"
              "8. Accessible – Requires no equipment and can be done anywhere",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "❤️ 3. Improves Cardiovascular Health",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• Incline walking is a great way to get your heart rate up safely. \n"
              "•Cardiovascular benefits:Strengthens the heartImproves circulationHelps manage blood pressureReduces LDL (bad cholesterol) \n"
              "• Long-term benefit: Lowers the risk of heart disease and stroke.\n\n"
              "Best results come from consistency. Walking in the morning, during lunch breaks, or after dinner are popular options.",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const SizedBox(height: 16),

            const Text(
              "💪 4. Builds Core Stability and Balance",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• Walking uphill naturally activates your core muscles to maintain posture.\n"
              "• Muscles involved:AbdominalsLower backHip flexors\n"
              "• Result: Improves balance, coordination, and overall core strength.\n"
              "• Suitable for all fitness levels\n"
              "• Helps form long-term healthy habits",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const Text(
              "🧠 5. Supports Mental Wellbeing",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• Like other aerobic activities, incline walking also benefits the mind..\n"
              "• Mental health benefits:Reduces stress and anxietyBoosts mood through endorphin releaseEnhances focus and cognitive function\n"
              "• Nature walks on real inclines: Add the bonus of nature therapy or green exercise.   \n"
              "• Suitable for all fitness levels\n"
              "• Helps form long-term healthy habits",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const Text(
              "🕒 6. Time-Efficient",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• You get more out of a shorter session compared to flat walking..\n"
              "• Why: More muscles engaged + higher heart rate = faster results\n"
              "• Nature walks on real inclines: Add the bonus of nature therapy or green exercise.   \n"
              "• Use case: Ideal for people with tight schedules who want a quick, effective workout.\n",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const Text(
              "🧬 7. Improves Insulin Sensitivity and Metabolism",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• Incline walking boosts metabolic rate both during and after the walk..\n"
              "• Effect: Enhances glucose uptake by muscles, helping manage blood sugar.\n"
              "• Great for:Weight managementType 2 diabetes prevention or managementMetabolic syndrome reduction\n",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const Text(
              "⚖️ 8. Low-Impact, Joint-Friendly",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• Unlike running, incline walking is easier on the joints while still being intense..\n"
              "• Great for:People with knee issuesOlder adultsRecovery from injury\n"
              "• Benefit: Promotes longevity in your fitness routine with less wear and tear.\n",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const Text(
              "⚙️ 9. Versatile and Customizable",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• Incline walking can be easily modified to fit your goals and fitness level.\n"
              "• Adjustable variables:Incline degree (e.g., 5%, 10%, 15%) Speed Duration\n"
              "• Benefit: Suitable for beginners, intermediate, and advanced exercisers..\n",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),

            const Text(
              "💤 10. Helps with Sleep and Recovery",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            const Text(
              "• Regular moderate-intensity exercise like incline walking can:\n"
              "• Improve sleep quality Reduce restlessness and insomnia\n"
              "• Support recovery from more intense workouts\n",
              style: TextStyle(fontSize: 14, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
