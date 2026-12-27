import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/profile.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notificationsEnabled = true;
  double reminderFrequency = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        title: const Text("Settings", style: TextStyle(color: AppColor.second)),
        backgroundColor: AppColor.third,
        elevation: 1,
        iconTheme: const IconThemeData(color: AppColor.second),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle("Schedule & Reminders"),
            _buildCard(
              child: Column(
                children: [
                  _buildSwitchTile(
                    title: "Enable Notifications",
                    value: notificationsEnabled,
                    onChanged: (val) => setState(() => notificationsEnabled = val),
                  ),
                  const Divider(),
                  _buildSliderTile(
                    title: "Reminder Frequency",
                    value: reminderFrequency,
                    onChanged: (val) => setState(() => reminderFrequency = val),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            _buildSectionTitle("Personalization"),
            _buildCard(
              child: ListTile(
                title: const Text("Theme"),
                trailing: OutlinedButton(
                  onPressed: () {},
                  child: const Text("Dark Mode"),
                ),
              ),
            ),
            const SizedBox(height: 40),
            _buildSectionTitle("Account & Privacy"),
            _buildCard(
              child: ListTile(
                title: const Text("Profile"),
                trailing: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColor.fourt,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () async {
                    SharedPreferences prefs = await SharedPreferences.getInstance();
                    String name = prefs.getString("name") ?? "Unknown";
                    int age = prefs.getInt("age") ?? 0;
                    double weight = prefs.getDouble("weight") ?? 0.0;
                    double height = prefs.getDouble("height") ?? 0.0;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Profile(
                          name: name,
                          age: age,
                          weight: weight,
                          height: height,
                        ),
                      ),
                    );
                  },
                  child: const Text("Profile", style: TextStyle(color: AppColor.third)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColor.second,
      ),
    );
  }

  Widget _buildCard({required Widget child}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: child,
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: const TextStyle(fontSize: 16)),
        Row(
          children: [
            Switch(
              value: value,
              activeColor: AppColor.fourt,
              onChanged: onChanged,
            ),
            Text(value ? "On" : "Off"),
          ],
        ),
      ],
    );
  }

  Widget _buildSliderTile({
    required String title,
    required double value,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontSize: 16)),
        Slider(
          value: value,
          onChanged: onChanged,
          activeColor: AppColor.fourt,
          inactiveColor: AppColor.eight,
        ),
      ],
    );
  }
}
