import 'package:flutter/material.dart';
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
            'Welcome to',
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
            'The tuner made for the oud and the voice. Play a string or '
            'sing a note, and Alsamee tells you the note in its Arabic name '
            'and how close you are to it.',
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
                    text: 'Arabic note names, quarter tones included',
                  ),
                  SizedBox(height: 12),
                  FeatureRow(
                    icon: Icons.graphic_eq,
                    text: 'Always the right octave: Karar or Jawab',
                  ),
                  SizedBox(height: 12),
                  FeatureRow(
                    icon: Icons.tune,
                    text: 'Any tuning: 440, 415, 392 Hz or your own',
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 24),

          // Language
          Text(
            'Choose your language',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(child: ChoicePill(label: 'العربية', height: 48)),
              SizedBox(width: 12),
              Expanded(
                child: ChoicePill(
                  label: 'English',
                  isSelected: true,
                  height: 48,
                ),
              ),
            ],
          ),
          SizedBox(height: 28),

          PrimaryButton(label: 'Get started', icon: Icons.arrow_forward),
        ],
      ),
    );
  }
}
