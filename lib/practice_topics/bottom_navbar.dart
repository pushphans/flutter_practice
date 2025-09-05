import 'package:flutter/material.dart';
import 'package:flutter_practice/practice_topics/alert_dialogs.dart';
import 'package:flutter_practice/practice_topics/animated_text.dart';
import 'package:flutter_practice/practice_topics/bottom_sheet.dart';
import 'package:flutter_practice/practice_topics/setting_page.dart';

class MyBottomNavBar extends StatefulWidget {
  const MyBottomNavBar({super.key});

  @override
  State<MyBottomNavBar> createState() => _MyBottomNavBarState();
}

class _MyBottomNavBarState extends State<MyBottomNavBar> {
  int selectedIndex = 0;
  final PageController pageController = PageController();

  void onTapped(int index) {
    setState(() {
      selectedIndex = index;
      pageController.jumpToPage(selectedIndex);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade300,

      body: PageView(
        controller: pageController,
        children: [
          MyAnimatedText(),
          AlertDialogClass(),
          SettingsPage(),
          MyBottomSheet(),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.add), label: "Add"),
        ],
        onTap: onTapped,
        currentIndex: selectedIndex,
        selectedItemColor: Colors.grey.shade800,
        unselectedItemColor: Colors.grey.shade500,
      ),
    );
  }
}
