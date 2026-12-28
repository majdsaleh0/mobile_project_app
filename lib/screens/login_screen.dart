import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/app_state.dart';
import '../data/app_texts.dart';
import '../logic/validators.dart';
import '../widgets/app_logo.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/text_link_row.dart';
import 'main_screen.dart';
import 'reset_password_screen.dart';
import 'sign_up_screen.dart';

// Log in with email and password.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // The Form's key: through it we call validate()
  final formKey = GlobalKey<FormState>();

  // Read what the user typed.
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  // Signs in an existing user with email and password.
  Future<void> logIn() async {
    // Stop if any field is invalid (error messages appear under the fields).
    if (!formKey.currentState!.validate()) return;

    String email = emailController.text.trim();

    try {
      // Ask Firebase to check the email and password.
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
            email: email,
            password: passwordController.text,
          );

      // The unique ID of the user who just logged in.
      String uid = userCredential.user!.uid;

      // READ ONCE: get the profile  users/{uid}  to bring back the settings.
      DocumentSnapshot<Map<String, dynamic>> snapshot =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (snapshot.exists) {
        // data() gives the document's fields as a Map.
        Map<String, dynamic> data = snapshot.data()!;

        // Accounts made before the settings were saved do not have these
        // fields, so we only use them if they are there.
        if (data['referenceHz'] != null) {
          referenceHz = data['referenceHz'];
        }
        if (data['language'] != null) {
          appLanguage.value = data['language']; // the whole app switches
        }
      }

      // After "await", make sure this screen is still open before using context.
      if (!mounted) return;

      // Login succeeded: go to the app and remove the welcome and log in
      // screens, so the back button does not return to them.
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => MainScreen()),
        (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      // e.code tells us what went wrong.
      if (!mounted) return;
      String message;
      if (e.code == 'invalid-credential' ||
          e.code == 'wrong-password' ||
          e.code == 'user-not-found') {
        message = tr(context, 'wrongEmailOrPassword');
      } else if (e.code == 'invalid-email') {
        message = tr(context, 'enterValidEmail');
      } else if (e.code == 'too-many-requests') {
        message = tr(context, 'tooManyAttempts');
      } else {
        message = '${tr(context, 'error')}: ${e.message}';
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    } on FirebaseException catch (e) {
      // Errors from Firestore (for example: permission-denied = check the rules).
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${tr(context, 'databaseError')}: ${e.code}')),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.all(24),
        children: [
          SizedBox(height: 40),
          AppLogo(size: 80),
          SizedBox(height: 20),
          Text(
            tr(context, 'welcomeBack'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            tr(context, 'loginSubtitle'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 32),

          Form(
            key: formKey,
            child: Column(
              children: [
                AppTextField(
                  label: tr(context, 'email'),
                  hint: 'name@example.com',
                  icon: Icons.email_outlined,
                  controller: emailController,
                  validator: (value) {
                    return checkEmail(context, value);
                  },
                ),
                SizedBox(height: 16),
                AppTextField(
                  label: tr(context, 'password'),
                  hint: tr(context, 'passwordHint'),
                  icon: Icons.lock_outline,
                  isPassword: true,
                  controller: passwordController,
                  validator: (value) {
                    // Firebase checks the password itself; here we only
                    // make sure the box is not empty.
                    if (value == null || value.isEmpty) {
                      return tr(context, 'enterPassword');
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  // Open the Reset password screen.
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResetPasswordScreen(),
                    ),
                  );
                },
                child: Text(tr(context, 'forgotPassword')),
              ),
            ],
          ),
          SizedBox(height: 12),

          PrimaryButton(
            label: tr(context, 'logIn'),
            icon: Icons.login,
            onPressed: logIn,
          ),
          SizedBox(height: 16),
          TextLinkRow(
            text: tr(context, 'noAccount'),
            linkText: tr(context, 'signUp'),
            onPressed: () {
              // Replace this screen with Sign up, so the two screens do
              // not pile up when the user goes back and forth.
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => SignUpScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
