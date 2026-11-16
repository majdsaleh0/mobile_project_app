import 'package:flutter/material.dart';
import 'app_colors.dart';

// The app's theme: a dark purple and pink look with the Cairo font.
// Screens read the text styles with Theme.of(context).textTheme.
// Every setting below says where you can see it in the app.
class AppTheme {
  static ThemeData dark = ThemeData(
    // 1. Scaffold Background Color
    // Example: the dark colour behind every screen (Welcome, Log in,
    // Sign up, Home, Profile, Tuning frequency).
    scaffoldBackgroundColor: AppColors.background,

    // 2. Font Family
    // Example: every text in the app is Cairo, Arabic and English alike:
    // "السميع" and "Alsamee" on the welcome screen.
    fontFamily: 'Cairo',

    // 3. Color Scheme
    // ColorScheme.dark — Flutter draws its own parts light on a dark
    //   background. Example: the white description under each choice on
    //   Tuning frequency ("Low tuning — old"), and the white arrow at the
    //   end of "Edit profile" on Profile.
    // primary — Example: the purple blinking cursor when you type in the
    //   Email box on Log in.
    colorScheme: ColorScheme.dark(primary: AppColors.purple),

    // 4. AppBar Theme — the bar at the top of Home, Profile and
    // Tuning frequency.
    appBarTheme: AppBarTheme(
      // Example: the bar is the same dark colour as the screen under it.
      backgroundColor: AppColors.background,
      // Example: the white tune icon at the top of Home.
      foregroundColor: AppColors.textPrimary,
      // Example: "Tuning wheel" and "Profile" sit in the middle of the bar.
      centerTitle: true,
      // Example: the bold, size 18 title "Tuning wheel".
      titleTextStyle: TextStyle(
        fontFamily: 'Cairo',
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    ),

    // 5. Text Theme
    textTheme: TextTheme(
      // Example: "السميع", the biggest text, on the welcome screen.
      headlineLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w800,
        color: AppColors.textPrimary,
      ),
      // Example: "Alsamee" (Welcome), "Welcome back" (Log in),
      // "Create your account" (Sign up), the name on Profile.
      headlineMedium: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
      // Example: "Choose your language" (Welcome), "My settings" and
      // "Account" (Profile).
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
      // Example: "Arabic note names, quarter tones included" in the
      // welcome card, "Tuning frequency" and "Language" on Profile.
      bodyLarge: TextStyle(fontSize: 14, color: AppColors.textPrimary),
      // Example: "Welcome to" (Welcome), "Log in to keep your tuning and
      // settings", "Don't have an account?", the email and "440 Hz" on
      // Profile.
      bodyMedium: TextStyle(fontSize: 13, color: AppColors.textSecondary),
      // Example: "The frequency you choose affects every note the tuner
      // shows" at the bottom of Tuning frequency.
      bodySmall: TextStyle(fontSize: 11, color: AppColors.textSecondary),
    ),

    // 6. Button Theme — the big buttons: "Get started", "Log in",
    // "Sign up", "Start listening", "Start quiz", "Log out".
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        // Example: the purple "Log in" button.
        backgroundColor: AppColors.purple,
        // Example: the white microphone icon and "Start listening" text.
        foregroundColor: AppColors.textPrimary,
        // Example: the round ends of every big button, "Start quiz" too
        // (it changes only its colours, in secondary_button.dart).
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      ),
    ),

    // 7. Text Button Theme — buttons that are only text.
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        // Example: the pink "Forgot password?" on Log in, and the pink
        // "Sign up" in "Don't have an account? Sign up".
        foregroundColor: AppColors.pink,
      ),
    ),
  );
}
