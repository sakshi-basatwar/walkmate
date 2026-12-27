import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';

class  WaterPage extends StatelessWidget {
  const  WaterPage({super.key});

  final List<Map<String, dynamic>> schedule = const [
    {"time": "6:00 AM", "color": AppColor.fifth},
    {"time": "7:00 AM", "color": AppColor.fifth},
    {"time": "8:30 AM", "color": AppColor.fifth},
    {"time": "9:30 AM", "color": AppColor.fifth},
    {"time": "10:00 AM", "color": AppColor.fifth},
     {"time": "11:00 AM", "color": AppColor.fifth},
    {"time": "12:30 PM", "color": AppColor.fifth},
     {"time": "01:30 PM", "color": AppColor.fifth},
    {"time": "2:00 PM", "color": AppColor.fifth},
    {"time": "3:30 PM", "color": AppColor.fourt},
    {"time": "4:00 PM", "color": AppColor.fourt},
    {"time": "5:30 PM", "color": AppColor.fourt},
    {"time": "6:00 PM", "color": AppColor.fourt},
    {"time": "8:30 PM", "color": AppColor.fourt},
    {"time": "9:30 PM", "color": AppColor.fourt},
    {"time": "10:00 PM", "color": AppColor.fourt},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.third,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            RichText(
              text: const TextSpan(
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                children: [
                  TextSpan(text: "Water Drinking ", style: TextStyle(color: AppColor.second)),
                  TextSpan(text: "Schedule", style: TextStyle(color: AppColor.fourt)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Icon(Icons.water_drop, size: 120, color: AppColor.fifth),
            const SizedBox(height: 10),
            const Text(
              "Today",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                itemCount: schedule.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = schedule[index];
                  return ListTile(
                    leading: Icon(
                      Icons.local_drink,
                      color: item["color"],
                      size: 28,
                    ),
                    title: Text(
                      item["time"],
                      style: const TextStyle(fontSize: 18),
                    ),
                    trailing: Icon(
                      Icons.water_drop,
                      color: item["color"],
                      size: 22,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}