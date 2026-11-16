import 'package:flutter/material.dart';
import '../data/app_data.dart';
import '../theme/app_colors.dart';
import '../widgets/cents_bar.dart';
import '../widgets/choice_pill.dart';
import '../widgets/help_button.dart';
import '../widgets/info_badge.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';
import '../widgets/tuner_wheel.dart';

// The home screen: the tuner. For now it shows one example reading,
// La Karar heard in tune; in a later milestone it will follow the
// microphone.
class TunerScreen extends StatelessWidget {
  const TunerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tuning wheel'),
        actions: [
          // The tuning frequency button. It will open the tuning
          // frequency screen in a later milestone.
          IconButton(icon: Icon(Icons.tune), onPressed: () {}),
          SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        children: [
          Center(child: HelpButton(label: 'Tap here to learn how to use it')),
          SizedBox(height: 12),
          Center(child: InfoBadge(text: 'Reference: 440 Hz')),
          SizedBox(height: 16),

          // The four octaves; the one heard is selected.
          // The longer names get a bigger flex, so they get more room.
          Row(
            children: [
              Expanded(
                flex: 2,
                child: ChoicePill(label: octaveNames[0], isSelected: true),
              ),
              SizedBox(width: 6),
              Expanded(flex: 2, child: ChoicePill(label: octaveNames[1])),
              SizedBox(width: 6),
              Expanded(flex: 3, child: ChoicePill(label: octaveNames[2])),
              SizedBox(width: 6),
              Expanded(flex: 4, child: ChoicePill(label: octaveNames[3])),
            ],
          ),
          SizedBox(height: 20),

          Center(
            child: TunerWheel(
              noteName: '${kararNotes[6].arabicName} ${arabicOctaveNames[0]}',
              frequencyText: '${kararNotes[6].frequency} Hz',
            ),
          ),
          SizedBox(height: 20),

          // The note heard, green because it is in tune.
          Text(
            '${kararNotes[6].latinName} ${octaveNames[0]}',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.inTune,
            ),
          ),
          SizedBox(height: 12),

          Center(child: CentsBar(cents: 3, label: 'In tune ✓')),
          SizedBox(height: 28),

          PrimaryButton(label: 'Start listening', icon: Icons.mic),
          SizedBox(height: 12),
          SecondaryButton(label: 'Start quiz', icon: Icons.quiz_outlined),
        ],
      ),
    );
  }
}
