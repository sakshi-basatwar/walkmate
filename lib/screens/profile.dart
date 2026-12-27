import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:walkmate/color/app_color.dart';

class Profile extends StatefulWidget {
  final String name;
  final int age;
  final double weight;
  final double height;

  const Profile({
    super.key,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  String? selectedImage;
  late TextEditingController nameController;
  late TextEditingController ageController;
  late TextEditingController weightController;
  late TextEditingController heightController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    ageController = TextEditingController(text: widget.age.toString());
    weightController = TextEditingController(text: widget.weight.toString());
    heightController = TextEditingController(text: widget.height.toString());
    _loadSavedImage();
  }

  Future<void> _loadSavedImage() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      selectedImage = prefs.getString('profile_image');
    });
  }

  Future<void> _saveProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("name", nameController.text);
    await prefs.setInt("age", int.tryParse(ageController.text) ?? 0);
    await prefs.setDouble(
      "weight",
      double.tryParse(weightController.text) ?? 0.0,
    );
    await prefs.setDouble(
      "height",
      double.tryParse(heightController.text) ?? 0.0,
    );
  }

  Future<void> _saveImage(String path) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('profile_image', path);
    setState(() {
      selectedImage = path;
    });
  }

  void _showImagePicker() {
    List<String> avatarAssets = [
      "assets/avatar/avatar1.png",
      "assets/avatar/avatar2.png",
      "assets/avatar/avater3.png",
      "assets/avatar/avatar4.png",
    ];

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Select Profile Avatar"),
        content: SizedBox(
          width: double.maxFinite,
          child: GridView.builder(
            shrinkWrap: true,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
            ),
            itemCount: avatarAssets.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  _saveImage(avatarAssets[index]);
                  Navigator.pop(context);
                },
                child: CircleAvatar(
                  radius: 40,
                  backgroundImage: AssetImage(avatarAssets[index]),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildProfileImage() {
    return GestureDetector(
      onTap: _showImagePicker,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircleAvatar(
            radius: 60,
            backgroundImage: selectedImage != null
                ? AssetImage(selectedImage!) as ImageProvider
                : const AssetImage("assets/default_avatar.png"),
          ),
          if (selectedImage == null)
            const Icon(Icons.add, size: 40, color: AppColor.second),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFF9AA2), AppColor.third],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.arrow_back,
                          color: AppColor.second,
                        ),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const Expanded(
                        child: Text(
                          "Profile",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                _buildProfileImage(),

                const SizedBox(height: 50),

                _buildInputBox(nameController, "Name"),
                const SizedBox(height: 15),
                _buildInputBox(ageController, "Age", isNumber: true),

                const SizedBox(height: 20),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30.0),
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildSmallBox(
                          weightController,
                          "Weight",
                          isNumber: true,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildSmallBox(
                          heightController,
                          "Height",
                          isNumber: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputBox(
    TextEditingController controller,
    String label, {
    bool isNumber = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        decoration: BoxDecoration(
          border: Border.all(color: AppColor.second, width: 1),
          borderRadius: BorderRadius.circular(12),
          color: AppColor.third.withOpacity(0.2),
        ),
        child: TextField(
          controller: controller,
          keyboardType: isNumber ? TextInputType.number : TextInputType.text,
          decoration: InputDecoration(
            labelText: label,
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  Widget _buildSmallBox(
    TextEditingController controller,
    String label, {
    bool isNumber = false,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        border: Border.all(color: AppColor.second, width: 1),
        borderRadius: BorderRadius.circular(12),
        color: AppColor.third.withOpacity(0.2),
      ),
      child: TextField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(labelText: label, border: InputBorder.none),
      ),
    );
  }
}
