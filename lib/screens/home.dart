import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/brisk.dart';
import 'package:walkmate/screens/casual.dart';
import 'package:walkmate/screens/chooseplan.dart';
import 'package:walkmate/screens/incline.dart';
import 'package:walkmate/screens/nutrition1.dart';
import 'package:walkmate/screens/nutrition4.dart';
import 'package:walkmate/screens/power.dart';
import 'profile.dart';

class HomePage extends StatefulWidget {
  final String name;
  final int age;
  final double weight;
  final double height;

  const HomePage({
    super.key,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? selectedImage;
  String choosePlanImage = "assets/images/plan.jpg";

  @override
  void initState() {
    super.initState();
    _loadProfileImage();
  }

  Future<void> _loadProfileImage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedImage = prefs.getString('profile_image');
    });
  }

  Future<void> _handleNutritionTap() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? completed = prefs.getBool('nutrition_completed');

    if (completed == true) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const NutritionMealPlanPage()),
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => NutritionPlanPage(
            name: widget.name,
            age: widget.age,
            weight: widget.weight,
            height: widget.height,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColor.third,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/sakshi.png"),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                SizedBox(
                  height: screenHeight * 0.5,
                  child: Stack(
                    children: [
                      Positioned(
                        top: 16,
                        left: 16,
                        child: GestureDetector(
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Profile(
                                  name: widget.name,
                                  age: widget.age,
                                  weight: widget.weight,
                                  height: widget.height,
                                ),
                              ),
                            );
                            _loadProfileImage();
                          },
                          child: CircleAvatar(
                            radius: 20,
                            backgroundColor: AppColor.third,
                            backgroundImage: selectedImage != null
                                ? (selectedImage!.startsWith('http')
                                          ? NetworkImage(selectedImage!)
                                          : AssetImage(selectedImage!))
                                      as ImageProvider
                                : null,
                            child: selectedImage == null
                                ? const Icon(
                                    Icons.person,
                                    color: AppColor.second,
                                  )
                                : null,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      buildWalkOption(
                        "Casual Walk",
                        "assets/images/casual.jpg",
                        CasualTabs(
                          name: widget.name,
                          age: widget.age,
                          weight: widget.weight,
                          height: widget.height,
                        ),
                      ),
                      buildWalkOption(
                        "Power Walk",
                        "assets/images/power.jpg",
                        PowerTabs(
                          name: widget.name,
                          age: widget.age,
                          weight: widget.weight,
                          height: widget.height,
                        ),
                      ),
                      buildWalkOption(
                        "Incline Walk",
                        "assets/images/incline.jpg",
                        InclineTabs(
                          name: widget.name,
                          age: widget.age,
                          weight: widget.weight,
                          height: widget.height,
                        ),
                      ),
                      buildWalkOption(
                        "Brisk Walk",
                        "assets/images/brisk.jpg",
                        BriskTabs(
                          name: widget.name,
                          age: widget.age,
                          weight: widget.weight,
                          height: widget.height,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ChoosePlanPage(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColor.third.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(color: AppColor.second, blurRadius: 4),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Choose your plan",
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColor.tweleve,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    minimumSize: const Size(
                                      double.infinity,
                                      45,
                                    ),
                                  ),
                                  onPressed: () {},
                                  child: const Text(
                                    "Free Plan",
                                    style: TextStyle(color: AppColor.second),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColor.tweleve,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    minimumSize: const Size(
                                      double.infinity,
                                      45,
                                    ),
                                  ),
                                  onPressed: () {},
                                  child: const Text(
                                    "Premium",
                                    style: TextStyle(color: AppColor.second),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            flex: 1,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: choosePlanImage.startsWith("http")
                                  ? Image.network(
                                      choosePlanImage,
                                      height: 100,
                                      fit: BoxFit.cover,
                                    )
                                  : Image.asset(
                                      choosePlanImage,
                                      height: 100,
                                      fit: BoxFit.cover,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GestureDetector(
                    onTap: _handleNutritionTap,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColor.third.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: const [
                          BoxShadow(color: AppColor.second, blurRadius: 4),
                        ],
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  "Set up Your",
                                  style: TextStyle(fontSize: 14),
                                ),
                                Text(
                                  "Nutrition",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: AppColor.tenth,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Get started →",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: AppColor.tenth,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Image.asset(
                            "assets/images/nutrition.jpg",
                            height: 60,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildWalkOption(String title, String imagePath, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => page));
      },
      child: Container(
        height: 160,
        width: 150,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: AppColor.second, blurRadius: 4)],
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
        alignment: Alignment.bottomCenter,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: AppColor.second.withOpacity(0.5),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12),
            ),
          ),
          child: Text(
            title,
            style: const TextStyle(
              color: AppColor.third,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
