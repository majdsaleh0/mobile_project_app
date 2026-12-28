import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/app_texts.dart';
import '../theme/app_colors.dart';

// The user's quiz scores, read LIVE from Firestore:  users/{uid}/scores
// A new score appears here by itself, and a deleted one disappears.
class ScoresScreen extends StatefulWidget {
  const ScoresScreen({super.key});

  @override
  State<ScoresScreen> createState() => _ScoresScreenState();
}

class _ScoresScreenState extends State<ScoresScreen> {
  // The signed-in user.
  final User user = FirebaseAuth.instance.currentUser!;

  // Reference to this user's scores collection:  users/{uid}/scores
  late final CollectionReference<Map<String, dynamic>> scoresRef;

  // The Stream is made ONCE here (not inside build), so the app does not
  // ask Firestore again every time the screen rebuilds.
  late final Stream<QuerySnapshot<Map<String, dynamic>>> scoresStream;

  @override
  void initState() {
    super.initState();
    scoresRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('scores');

    // READ LIVE: snapshots() sends the list again after every change.
    // orderBy: newest scores first.
    scoresStream = scoresRef.orderBy('createdAt', descending: true).snapshots();
  }

  // DELETE: remove one score.
  Future<void> deleteScore(String scoreId) async {
    await scoresRef.doc(scoreId).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'myScores'))),

      // StreamBuilder: builds the list again every time Firestore sends it.
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: scoresStream,
        builder: (context, snapshot) {
          // Errors, for example permission-denied (check the rules).
          if (snapshot.hasError) {
            return Center(
              child: Text('${tr(context, 'error')}: ${snapshot.error}'),
            );
          }
          // Waiting for the first result.
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          // docs = the list of score documents.
          final docs = snapshot.data!.docs;
          if (docs.isEmpty) {
            return Center(
              child: Text(
                tr(context, 'noScoresYet'),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.all(20),
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final scoreDoc = docs[index];
              final int score = scoreDoc['score']; // read one field
              final int averageCents = scoreDoc['averageCents'];

              return Card(
                color: AppColors.card,
                elevation: 0,
                margin: EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ListTile(
                  leading: Icon(Icons.emoji_events, color: AppColors.pink),
                  title: Text(
                    '$score / 10',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  subtitle: Text(
                    '${tr(context, 'averageDistance')}: '
                    '$averageCents ${tr(context, 'cents')}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),

                  // Trash icon = delete this score (scoreDoc.id = its ID).
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => deleteScore(scoreDoc.id),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
