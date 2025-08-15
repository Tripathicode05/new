import 'package:flutter/material.dart';
import 'package:myapp/screens/bottomnav/nav_screen2.dart';
import 'package:myapp/screens/bottomnav/nav_screen3.dart';
//import 'package:myapp/screens/chat_screen/chat_screen.dart';
import 'package:myapp/screens/home_screen/home_screen.dart';

class BottomNavScreen extends StatefulWidget {
  const BottomNavScreen({super.key});

  @override
  State<BottomNavScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavScreen> {
  int currentIndex = 0;
  List<Widget> pages = [
    const HomeScreen(),
    NavScreen2(), // Placeholder for Add/Contacts screen
    NavScreen3(), // Placeholder for Profile screen
  ];

  @override
  Widget build(BuildContext context) {
    bool isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDarkMode ? const Color(0xFF1f272e) : const Color(0xFFf3f4f6),
          border: Border(
            top: BorderSide(
              color: isDarkMode ? const Color(0xFF2b3640) : const Color(0xFFe7edf4),
              width: 1.0,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 8.0, bottom: 20.0), // Padding adjusted to match design
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: Icon(
                  Icons.chat_bubble, // Chats icon
                  size: 24,
                  color: currentIndex == 0
                      ? (isDarkMode ? Colors.white : const Color(0xFF0d141c))
                      : (isDarkMode ? const Color(0xFF9daebe) : const Color(0xFF49739c)),
                ),
                onPressed: () {
                  setState(() {
                    currentIndex = 0;
                  });
                },
              ),
              IconButton(
                icon: Icon(
                  Icons.add_circle_outline, // Add icon
                  size: 24,
                  color: currentIndex == 1
                      ? (isDarkMode ? Colors.white : const Color(0xFF0d141c))
                      : (isDarkMode ? const Color(0xFF9daebe) : const Color(0xFF49739c)),
                ),
                onPressed: () {
                  setState(() {
                    currentIndex = 1;
                  });
                },
              ),
              IconButton(
                icon: Icon(
                  Icons.person_outline, // Profile icon
                  size: 24,
                  color: currentIndex == 2
                      ? (isDarkMode ? Colors.white : const Color(0xFF0d141c))
                      : (isDarkMode ? const Color(0xFF9daebe) : const Color(0xFF49739c)),
                ),
                onPressed: () {
                  setState(() {
                    currentIndex = 2;
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}