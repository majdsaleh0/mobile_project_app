import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/app_state.dart';
import '../data/app_texts.dart';
import '../theme/app_colors.dart';
import '../widgets/primary_button.dart';
import '../widgets/profile_tile.dart';
import 'login_screen.dart';
import 'reference_screen.dart';

// The user's profile: who they are, their settings, and their account.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // The signed-in user (we only reach this screen after log in or sign up).
  final User user = FirebaseAuth.instance.currentUser!;

  // Reference to the profile document:  users/{uid}
  late final DocumentReference<Map<String, dynamic>> userDoc;

  // Reading the profile. Made in initState (not inside build), so the app
  // does not ask Firestore again every time the screen rebuilds.
  late Future<DocumentSnapshot<Map<String, dynamic>>> profileFuture;

  @override
  void initState() {
    super.initState();
    userDoc = FirebaseFirestore.instance.collection('users').doc(user.uid);

    // READ ONCE: get() returns the document one time.
    profileFuture = userDoc.get();
  }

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
      await saveSettings();
    }
  }

  // English <-> Arabic. The whole app switches (see main.dart).
  Future<void> switchLanguage() async {
    appLanguage.value = appLanguage.value == 'en' ? 'ar' : 'en';
    await saveSettings();
  }

  // UPDATE: save the settings in the profile document  users/{uid},
  // so they come back the next time the user logs in.
  // update() changes only these two fields; the name and email stay.
  Future<void> saveSettings() async {
    try {
      await userDoc.update({
        'referenceHz': referenceHz,
        'language': appLanguage.value,
      });
    } on FirebaseException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${tr(context, 'databaseError')}: ${e.code}')),
      );
    }
  }

  // Opens a screen, then reads the profile again: the name may have
  // changed there.
  Future<void> openAndRefresh(String routeName) async {
    await Navigator.pushNamed(context, routeName);
    if (mounted) {
      setState(() {
        profileFuture = userDoc.get();
      });
    }
  }

  // Change password: Firebase sends an email with a link to choose a new
  // password, to the signed-in user's own email.
  Future<void> changePassword() async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: user.email!);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(tr(context, 'passwordLinkSent'))),
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${tr(context, 'error')}: ${e.message}')),
      );
    }
  }

  // Signs the user out and returns to the Log in screen.
  Future<void> logOut() async {
    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'profile'))),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          // Picture, name and email
          Center(
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.card,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.pink, width: 2),
              ),
              child: Icon(Icons.person, size: 56, color: AppColors.pink),
            ),
          ),
          SizedBox(height: 12),

          // The name: FutureBuilder (read once from Firestore).
          FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
            future: profileFuture,
            builder: (context, snapshot) {
              // Still loading.
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Text(
                  tr(context, 'loadingProfile'),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium,
                );
              }
              // No profile (for example, an account made before Firestore).
              if (!snapshot.hasData || !snapshot.data!.exists) {
                return Text(
                  tr(context, 'welcome'),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                );
              }
              // data() gives the document's fields as a Map.
              final data = snapshot.data!.data()!;
              return Text(
                '${data['name']}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              );
            },
          ),

          // The email of the signed-in user (from Authentication).
          Text(
            user.email ?? '',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 24),

          // Settings
          Text(
            tr(context, 'mySettings'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 8),
          Card(
            color: AppColors.card,
            elevation: 0,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                ProfileTile(
                  icon: Icons.tune,
                  title: tr(context, 'tuningFrequency'),
                  value: '$referenceHz Hz',
                  onTap: openReference,
                ),
                Divider(color: AppColors.border, height: 1),
                ProfileTile(
                  icon: Icons.language,
                  title: tr(context, 'language'),
                  value: tr(context, 'languageName'),
                  onTap: switchLanguage,
                ),
              ],
            ),
          ),
          SizedBox(height: 20),

          // Account
          Text(
            tr(context, 'account'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 8),
          Card(
            color: AppColors.card,
            elevation: 0,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              children: [
                ProfileTile(
                  icon: Icons.emoji_events_outlined,
                  title: tr(context, 'myScores'),
                  onTap: () {
                    Navigator.pushNamed(context, '/scores');
                  },
                ),
                Divider(color: AppColors.border, height: 1),
                ProfileTile(
                  icon: Icons.edit_outlined,
                  title: tr(context, 'editProfile'),
                  onTap: () {
                    openAndRefresh('/editProfile');
                  },
                ),
                Divider(color: AppColors.border, height: 1),
                ProfileTile(
                  icon: Icons.lock_outline,
                  title: tr(context, 'changePassword'),
                  onTap: changePassword,
                ),
              ],
            ),
          ),
          SizedBox(height: 28),

          PrimaryButton(
            label: tr(context, 'logOut'),
            icon: Icons.logout,
            onPressed: logOut,
          ),
        ],
      ),
    );
  }
}
