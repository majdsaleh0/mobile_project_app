import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'data/app_state.dart';
import 'screens/change_password_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/login_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/sign_up_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(AlsameeApp());
}

class AlsameeApp extends StatelessWidget {
  const AlsameeApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ValueListenableBuilder listens to appLanguage: each time the language
    // changes (Welcome or Profile), it builds the app again in it.
    return ValueListenableBuilder<String>(
      valueListenable: appLanguage,
      builder: (context, language, child) {
        return MaterialApp(
          title: 'Alsamee',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.dark,

          // The language. Arabic also turns every screen right to left.
          locale: Locale(language),
          supportedLocales: [Locale('en'), Locale('ar')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,

          // The first screen.
          home: WelcomeScreen(),

          // Screens opened by name, with Navigator.pushNamed (course).
          routes: {
            '/login': (context) => LoginScreen(),
            '/signup': (context) => SignUpScreen(),
            '/quiz': (context) => QuizScreen(),
            '/editProfile': (context) => EditProfileScreen(),
            '/changePassword': (context) => ChangePasswordScreen(),
          },
        );
      },
    );
  }
}
