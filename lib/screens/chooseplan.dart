import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import 'package:walkmate/color/app_color.dart';

class ChoosePlanPage extends StatefulWidget {
  const ChoosePlanPage({super.key});

  @override
  State<ChoosePlanPage> createState() => _ChoosePlanPageState();
}

class _ChoosePlanPageState extends State<ChoosePlanPage> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _onPlanSelected(String planName) {
    _confettiController.play();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("🎉 Congratulations!"),
        content: Text("You have selected the $planName plan."),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  Widget _buildPlanCard({
    required String title,
    required IconData icon,
    required List<String> features,
    required Color iconColor,
    required String planName,
  }) {
    return GestureDetector(
      onTap: () => _onPlanSelected(planName),
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: AppColor.third,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: AppColor.second,
              blurRadius: 6,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Icon(icon, color: iconColor, size: 28),
              ],
            ),
            const SizedBox(height: 8),
            ...features.map(
              (f) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: AppColor.second,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(f, style: const TextStyle(fontSize: 16)),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: const Color.fromARGB(255, 255, 183, 175),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColor.second),
              onPressed: () => Navigator.pop(context),
            ),
            title: const Text(
              "Choose Your Plan",
              style: TextStyle(color: AppColor.second),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildPlanCard(
                  title: "Free Plan",
                  icon: Icons.free_breakfast,
                  iconColor: Colors.purple,
                  planName: "Free",
                  features: [
                    "Basic Walking Schedule",
                    "Ploupled",
                    "Track Distance",
                    "Set Reminders",
                  ],
                ),
                _buildPlanCard(
                  title: "Premium Plan",
                  icon: Icons.diamond,
                  iconColor: AppColor.fifth,
                  planName: "Premium",
                  features: [
                    "Training plan",
                    "Analytics",
                    "Access to Guidance",
                    "Priority Support",
                  ],
                ),
              ],
            ),
          ),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: ConfettiWidget(
            confettiController: _confettiController,
            blastDirectionality: BlastDirectionality.explosive,
            shouldLoop: false,
            colors: const [
              AppColor.fourt,
              AppColor.fifth,
              AppColor.tenth,
              AppColor.eleven,
            ],
          ),
        ),
      ],
    );
  }
}
