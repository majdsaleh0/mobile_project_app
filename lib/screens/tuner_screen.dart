import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/app_state.dart';
import '../data/app_texts.dart';
import '../logic/note_finder.dart';
import '../logic/pitch_listener.dart';
import '../models/note_reading.dart';
import '../theme/app_colors.dart';
import '../widgets/cents_bar.dart';
import '../widgets/choice_pill.dart';
import '../widgets/info_badge.dart';
import '../widgets/primary_button.dart';
import '../widgets/secondary_button.dart';
import '../widgets/tuner_wheel.dart';
import 'reference_screen.dart';

// The home screen: the tuner. "Start listening" turns the microphone on,
// and every note heard is shown: its name, its octave, and how far it is
// from the note.
class TunerScreen extends StatefulWidget {
  const TunerScreen({super.key});

  @override
  State<TunerScreen> createState() => _TunerScreenState();
}

class _TunerScreenState extends State<TunerScreen> {
  PitchListener listener = PitchListener();
  bool isListening = false;
  bool micRefused = false;

  // The last note heard, or null before any.
  NoteReading? reading;

  Future<void> startListening() async {
    bool started = await listener.start((frequency) {
      NoteReading? found = findNote(frequency);
      if (found != null && mounted) {
        setState(() {
          reading = found;
        });
      }
    });
    setState(() {
      isListening = started;
      micRefused = !started;
    });
  }

  Future<void> stopListening() async {
    await listener.stop();
    setState(() {
      isListening = false;
      reading = null;
    });
  }

  // Opens the tuning frequency screen with the current one selected, and
  // waits for the user's choice (sent back with Navigator.pop).
  Future<void> openReference() async {
    int? chosen = await Navigator.push<int>(
      context,
      MaterialPageRoute(
        builder: (context) => ReferenceScreen(currentHz: referenceHz),
      ),
    );
    if (chosen != null && mounted) {
      setState(() {
        referenceHz = chosen;
      });

      // UPDATE: save the new frequency in the profile  users/{uid}.
      try {
        String uid = FirebaseAuth.instance.currentUser!.uid;
        await FirebaseFirestore.instance.collection('users').doc(uid).update({
          'referenceHz': referenceHz,
        });
      } on FirebaseException catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${tr(context, 'databaseError')}: ${e.code}')),
        );
      }
    }
  }

  Future<void> openQuiz() async {
    // The quiz uses the microphone itself.
    if (isListening) {
      await stopListening();
    }
    if (mounted) {
      Navigator.pushNamed(context, '/quiz');
    }
  }

  // Leaving the screen (another tab, or logging out) stops the microphone.
  @override
  void dispose() {
    listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Within 8 cents of the note counts as in tune.
    bool inTune = reading != null && reading!.cents.abs() <= 8;
    int cents = reading == null ? 0 : reading!.cents.round().clamp(-45, 45);

    String centsLabel = '';
    Color centsColor = AppColors.textMuted;
    if (reading != null) {
      if (inTune) {
        centsLabel = tr(context, 'inTune');
        centsColor = AppColors.inTune;
      } else if (cents > 0) {
        centsLabel = '${tr(context, 'sharp')} $cents ${tr(context, 'cents')}';
        centsColor = Colors.orange;
      } else {
        centsLabel =
            '${tr(context, 'flat')} ${cents.abs()} ${tr(context, 'cents')}';
        centsColor = Colors.orange;
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(tr(context, 'tuningWheel')),
        actions: [
          // The tuning frequency button.
          IconButton(icon: Icon(Icons.tune), onPressed: openReference),
          SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        children: [
          Center(
            child: InfoBadge(
              text: '${tr(context, 'reference')}: $referenceHz Hz',
            ),
          ),
          SizedBox(height: 16),

          // The four octaves; the one heard is selected.
          // The longer names get a bigger flex, so they get more room.
          Row(
            children: [
              Expanded(
                flex: 2,
                child: ChoicePill(
                  label: octaveName(context, 0),
                  isSelected: reading?.octave == 0,
                ),
              ),
              SizedBox(width: 6),
              Expanded(
                flex: 2,
                child: ChoicePill(
                  label: octaveName(context, 1),
                  isSelected: reading?.octave == 1,
                ),
              ),
              SizedBox(width: 6),
              Expanded(
                flex: 3,
                child: ChoicePill(
                  label: octaveName(context, 2),
                  isSelected: reading?.octave == 2,
                ),
              ),
              SizedBox(width: 6),
              Expanded(
                flex: 4,
                child: ChoicePill(
                  label: octaveName(context, 3),
                  isSelected: reading?.octave == 3,
                ),
              ),
            ],
          ),
          SizedBox(height: 20),

          Center(
            child: TunerWheel(
              // In the app's language: Latin letters in English.
              noteName:
                  reading == null ? '—' : shortNoteName(context, reading!),
              octaveName:
                  reading == null ? '' : octaveName(context, reading!.octave),
              frequencyText:
                  reading == null
                      ? ''
                      : '${reading!.frequency.toStringAsFixed(1)} Hz',
            ),
          ),
          SizedBox(height: 20),

          // The note heard: green when in tune. Before any note, what to do.
          Text(
            reading != null
                ? noteName(context, reading!)
                : (isListening
                    ? tr(context, 'listening')
                    : tr(context, 'tapToStart')),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color:
                  reading == null
                      ? AppColors.textMuted
                      : (inTune ? AppColors.inTune : AppColors.textPrimary),
            ),
          ),
          SizedBox(height: 12),

          Center(
            child: CentsBar(cents: cents, label: centsLabel, color: centsColor),
          ),
          SizedBox(height: 28),

          PrimaryButton(
            label:
                isListening
                    ? tr(context, 'stopListening')
                    : tr(context, 'startListening'),
            icon: isListening ? Icons.stop : Icons.mic,
            onPressed: isListening ? stopListening : startListening,
          ),
          SizedBox(height: 12),
          SecondaryButton(
            label: tr(context, 'startQuiz'),
            icon: Icons.quiz_outlined,
            onPressed: openQuiz,
          ),

          // Only shown if the user did not allow the microphone.
          if (micRefused)
            Container(
              padding: EdgeInsets.only(top: 12),
              child: Text(
                tr(context, 'micRefused'),
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.redAccent),
              ),
            ),
        ],
      ),
    );
  }
}
