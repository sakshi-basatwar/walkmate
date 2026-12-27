import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/briskevening.dart';
import 'package:walkmate/screens/briskmorning.dart';
import 'package:walkmate/screens/briskprofile.dart';

class BriskTabs extends StatefulWidget {
  final String name;
  final int age;
  final double weight;
  final double height;

  const BriskTabs({
    super.key,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });

  @override
  State<BriskTabs> createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<BriskTabs> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      BriskMorning(
        name: widget.name,
        age: widget.age,
        weight: widget.weight,
        height: widget.height,
      ),
      BriskEvening(
        name: widget.name,
        age: widget.age,
        weight: widget.weight,
        height: widget.height,
      ),
      BriskProfile(
        name: widget.name,
        age: widget.age,
        weight: widget.weight,
        height: widget.height,
      ),
    ];

    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: AppColor.fifth,
        unselectedItemColor: AppColor.eight,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.wb_sunny), label: 'Morning'),
          BottomNavigationBarItem(
            icon: Icon(Icons.nights_stay),
            label: 'Evening',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
