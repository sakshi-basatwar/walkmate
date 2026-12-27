import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/tabs.dart';

class UserDetailsPage extends StatefulWidget {
  const UserDetailsPage({super.key});

  @override
  State<UserDetailsPage> createState() => _UserDetailsPageState();
}

class _UserDetailsPageState extends State<UserDetailsPage> {
  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final weightController = TextEditingController();
  final heightController = TextEditingController();

  void _navigateToTabs() async {
    if (nameController.text.isEmpty ||
        ageController.text.isEmpty ||
        weightController.text.isEmpty ||
        heightController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please fill all fields correctly"),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColor.fourt,
        ),
      );
      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('name', nameController.text);
    await prefs.setInt('age', int.parse(ageController.text));
    await prefs.setDouble('weight', double.parse(weightController.text));
    await prefs.setDouble('height', double.parse(heightController.text));

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => Tabs(
          name: nameController.text,
          age: int.parse(ageController.text),
          height: double.parse(heightController.text),
          weight: double.parse(weightController.text),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.third,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 20),
          child: Column(
            children: [
              const SizedBox(height: 50),
              const Icon(
                Icons.directions_walk_rounded,
                size: 110,
                color: AppColor.fourt,
              ),
              const SizedBox(height: 30),
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 24),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColor.fourt),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    RichText(
                      text: const TextSpan(
                        children: [
                          TextSpan(
                            text: "Get To ",
                            style: TextStyle(
                              fontSize: 22,
                              color: AppColor.second,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(
                            text: "Know !!",
                            style: TextStyle(
                              fontSize: 22,
                              color: AppColor.fourt,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    buildTextField("Name", nameController, TextInputType.name),
                    buildTextField("Age", ageController, TextInputType.number),
                    buildTextField(
                      "Weight",
                      weightController,
                      TextInputType.number,
                    ),
                    buildTextField(
                      "Height",
                      heightController,
                      TextInputType.number,
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _navigateToTabs,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.fourt,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: const Text(
                          "Next",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColor.third,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTextField(
    String label,
    TextEditingController controller,
    TextInputType type,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(
          hintText: label,
          hintStyle: const TextStyle(color: AppColor.second),
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 20,
          ),
          filled: true,
          fillColor: AppColor.third,
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: AppColor.second),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}
