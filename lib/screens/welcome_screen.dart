import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_texts.dart';
import '../theme/app_colors.dart';
import '../widgets/app_logo.dart';
import '../widgets/choice_pill.dart';
import '../widgets/feature_row.dart';
import '../widgets/primary_button.dart';

// The first screen: welcomes the user, says what the app does, and asks
// for the language.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.all(24),
        children: [
          SizedBox(height: 24),
          AppLogo(),
          SizedBox(height: 16),

          // Welcome, and the app's name in Arabic and English
          Text(
            tr(context, 'welcomeTo'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          Text(
            'السميع',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          Text(
            'Alsamee',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: 10),
          Text(
            tr(context, 'welcomeText'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 20),

          // What the app does
          Card(
            color: AppColors.card,
            elevation: 0,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Container(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  FeatureRow(
                    icon: Icons.music_note,
                    text: tr(context, 'feature1'),
                  ),
                  SizedBox(height: 12),
                  FeatureRow(
                    icon: Icons.graphic_eq,
                    text: tr(context, 'feature2'),
                  ),
                  SizedBox(height: 12),
                  FeatureRow(icon: Icons.tune, text: tr(context, 'feature3')),
                ],
              ),
            ),
          ),
          SizedBox(height: 24),

          // Language: tapping one changes appLanguage, and the whole app
          // switches to it (see main.dart).
          Text(
            tr(context, 'chooseLanguage'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    appLanguage.value = 'ar';
                  },
                  child: ChoicePill(
                    label: 'العربية',
                    isSelected: appLanguage.value == 'ar',
                    height: 48,
                  ),
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    appLanguage.value = 'en';
                  },
                  child: ChoicePill(
                    label: 'English',
                    isSelected: appLanguage.value == 'en',
                    height: 48,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 28),

          PrimaryButton(
            label: tr(context, 'getStarted'),
            icon: Icons.arrow_forward,
            onPressed: () {
              // Named route, registered in main.dart.
              Navigator.pushNamed(context, '/login');
            },
          ),
        ],
      ),
    );
  }
}
