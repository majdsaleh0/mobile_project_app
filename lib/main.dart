import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/reference_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/tuner_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(AlsameeApp());
}

// Milestone 1 has no navigation yet: the app shows one screen.
// To see another one, change the number in `home: screens[...]`.
final List<Widget> screens = [
  WelcomeScreen(), // 0 - welcome: about the app, and the language
  LoginScreen(), // 1 - log in
  SignUpScreen(), // 2 - sign up (create an account)
  TunerScreen(), // 3 - home: the tuner
  ProfileScreen(), // 4 - profile
  ReferenceScreen(), // 5 - tuning frequency (from the home's tune button)
];

class AlsameeApp extends StatelessWidget {
  const AlsameeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alsamee',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: screens[4],
    );
  }
}
