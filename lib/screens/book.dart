import 'package:flutter/material.dart';
import 'package:walkmate/color/app_color.dart';
import 'package:walkmate/screens/bookfour.dart';
import 'package:walkmate/screens/bookone.dart';
import 'package:walkmate/screens/bookthree.dart';
import 'package:walkmate/screens/booktwo.dart';

class BookPage extends StatelessWidget {
  const BookPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColor.third, Color(0xFFFFB6C1)], // soft pink fade
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Book ",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColor.second,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    const Text(
                      "Store",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColor.fourt,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Image.asset("assets/images/book.jpg", height: 40),
                  ],
                ),
                const SizedBox(height: 20),

                // Grid view
                Expanded(
                  child: GridView.count(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    childAspectRatio: 0.75,
                    children: [
                      _buildBookItem(
                        context,
                        "assets/images/book1.jpg",
                        const Book1Screen(),
                      ),
                      _buildBookItem(
                        context,
                        "assets/images/book2.jpg",
                        const Book2Screen(),
                      ),
                      _buildBookItem(
                        context,
                        "assets/images/book3.jpg",
                        const Book3Screen(),
                      ),
                      _buildBookItem(
                        context,
                        "assets/images/book4.jpg",
                        const Book4Screen(),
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

  Widget _buildBookItem(BuildContext context, String imagePath, Widget page) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.asset(imagePath, fit: BoxFit.cover),
      ),
    );
  }
}
