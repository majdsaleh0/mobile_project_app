import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/app_texts.dart';
import '../logic/note_finder.dart';
import '../logic/pitch_listener.dart';
import '../models/note_reading.dart';
import '../widgets/primary_button.dart';
import '../widgets/score_circle.dart';
import '../widgets/secondary_button.dart';

// The quiz: the app listens for 10 seconds while the user sings or plays,
// then gives a score out of 10 for how close the notes were.
class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const int quizSeconds = 10;

  PitchListener listener = PitchListener();

  // Counts the seconds down, once a second.
  Timer? timer;

  // Where the quiz is: 'ready', 'listening' or 'done'.
  String step = 'ready';
  int secondsLeft = quizSeconds;
  bool micRefused = false;

  // How far each note heard was from the closest note, in cents.
  List<double> distances = [];

  // The last note heard, shown while listening.
  NoteReading? lastReading;

  Future<void> startQuiz() async {
    distances.clear();
    lastReading = null;
    secondsLeft = quizSeconds;

    bool started = await listener.start((frequency) {
      NoteReading? found = findNote(frequency);
      if (found != null && step == 'listening' && mounted) {
        setState(() {
          lastReading = found;
          distances.add(found.cents.abs());
        });
      }
    });

    if (!started) {
      setState(() {
        micRefused = true;
      });
      return;
    }

    setState(() {
      micRefused = false;
      step = 'listening';
    });

    // Runs every second: one second less, and the end at 0.
    timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        secondsLeft--;
      });
      if (secondsLeft == 0) {
        finishQuiz();
      }
    });
  }

  Future<void> finishQuiz() async {
    // Already finished (the timer and the Stop button can both call this).
    if (step != 'listening') return;

    timer?.cancel();
    await listener.stop();
    if (mounted) {
      setState(() {
        step = 'done';
      });
    }

    // Save the score only if at least one note was heard.
    if (distances.isNotEmpty) {
      await saveScore();
    }
  }

  // CREATE: add() saves the score as a new document with an automatic ID,
  // in this user's scores collection:  users/{uid}/scores
  Future<void> saveScore() async {
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .collection('scores')
          .add({
            'score': score(),
            'averageCents': averageDistance().round(),
            'createdAt': FieldValue.serverTimestamp(),
          });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(tr(context, 'scoreSaved'))),
      );
    } on FirebaseException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${tr(context, 'databaseError')}: ${e.code}')),
      );
    }
  }

  // The average distance from the notes, in cents.
  double averageDistance() {
    double total = 0;
    for (double distance in distances) {
      total += distance;
    }
    return total / distances.length;
  }

  // 0 cents away on average = 10 out of 10. 50 cents (half-way to the
  // next note) = 0. Each 5 cents costs one point.
  int score() {
    if (distances.isEmpty) {
      return 0;
    }
    return (10 - averageDistance() / 5).round().clamp(0, 10);
  }

  String scoreComment() {
    int result = score();
    if (result == 10) return tr(context, 'scorePerfect');
    if (result >= 8) return tr(context, 'scoreGreat');
    if (result >= 5) return tr(context, 'scoreGood');
    return tr(context, 'scoreLow');
  }

  @override
  void dispose() {
    timer?.cancel();
    listener.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // What the circle shows at each step.
    String bigText = '?';
    String smallText = '';
    if (step == 'listening') {
      bigText = '$secondsLeft';
      smallText = tr(context, 'secondsLeft');
    } else if (step == 'done') {
      bigText = distances.isEmpty ? '—' : '${score()} / 10';
      smallText = tr(context, 'yourScore');
    }

    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'quiz'))),
      body: ListView(
        padding: EdgeInsets.all(24),
        children: [
          Text(
            tr(context, 'quizIntro'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 28),

          Center(child: ScoreCircle(bigText: bigText, smallText: smallText)),
          SizedBox(height: 24),

          // While listening: the note heard now.
          if (step == 'listening')
            Text(
              lastReading == null
                  ? tr(context, 'listening')
                  : noteName(context, lastReading!),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),

          // At the end: how it went.
          if (step == 'done' && distances.isNotEmpty) ...[
            Text(
              scoreComment(),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            SizedBox(height: 4),
            Text(
              '${tr(context, 'averageDistance')}: '
              '${averageDistance().round()} ${tr(context, 'cents')}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
          if (step == 'done' && distances.isEmpty)
            Text(
              tr(context, 'noNotesHeard'),
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          SizedBox(height: 32),

          if (step == 'ready')
            PrimaryButton(
              label: tr(context, 'startTheQuiz'),
              icon: Icons.play_arrow,
              onPressed: startQuiz,
            ),
          if (step == 'listening')
            SecondaryButton(
              label: tr(context, 'stop'),
              icon: Icons.stop,
              onPressed: finishQuiz,
            ),
          if (step == 'done')
            PrimaryButton(
              label: tr(context, 'tryAgain'),
              icon: Icons.refresh,
              onPressed: startQuiz,
            ),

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
