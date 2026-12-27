import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/book.dart';
import 'package:walkmate/screens/home.dart';
import 'package:walkmate/screens/settings.dart';
import 'package:walkmate/screens/water.dart';


class Tabs extends StatefulWidget {
  final String name;
  final int age;
  final double height;
  final double weight;

  const Tabs({
    super.key,
    required this.name,
    required this.age,
    required this.height,
    required this.weight,
  });

  @override
  State<Tabs> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<Tabs> {
  int _selectedIndex = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      HomePage(
        name: widget.name,
        age: widget.age,
        height: widget.height,
        weight: widget.weight,
      ),
      const WaterPage(),
      const BookPage(),
      const SettingsPage(),
    ];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppColor.fourt,
        unselectedItemColor: AppColor.eight,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.water_drop),
            label: "Water",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: "book",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }
}