import 'package:flutter/material.dart';
import '../data/app_texts.dart';
import '../theme/app_colors.dart';
import 'profile_screen.dart';
import 'tuner_screen.dart';

// The app after logging in: Home and Profile, with a bottom navigation
// bar to switch between them. It is a StatefulWidget because it remembers
// which tab is open.
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // 0 = Home, 1 = Profile
  int currentTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // The open tab's screen.
      body: currentTab == 0 ? TunerScreen() : ProfileScreen(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentTab,
        onTap: (index) {
          setState(() {
            currentTab = index;
          });
        },
        backgroundColor: AppColors.card,
        elevation: 0, // no shadow line above the bar
        selectedItemColor: AppColors.pink,
        unselectedItemColor: AppColors.textMuted,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.graphic_eq),
            label: tr(context, 'home'),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: tr(context, 'profile'),
          ),
        ],
      ),
    );
  }
}
