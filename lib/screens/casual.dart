import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/casualevening.dart';
import 'package:walkmate/screens/casualmorning.dart';
import 'package:walkmate/screens/casualprofile.dart';

class CasualTabs extends StatefulWidget {
  final String name;
  final int age;
  final double weight;
  final double height;

  const CasualTabs({
    super.key,
    required this.name,
    required this.age,
    required this.weight,
    required this.height,
  });

  @override
  State<CasualTabs> createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<CasualTabs> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      CasualMorning(
        name: widget.name,
        age: widget.age,
        weight: widget.weight,
        height: widget.height,
      ),
      CasualEvening(
        name: widget.name,
        age: widget.age,
        weight: widget.weight,
        height: widget.height,
      ),
      CasualProfile(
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
          BottomNavigationBarItem(
            icon: Icon(Icons.wb_sunny),
            label: 'Morning',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.nights_stay),
            label: 'Evening',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}