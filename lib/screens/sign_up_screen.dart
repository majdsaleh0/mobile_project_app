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
import 'login_screen.dart';
import 'main_screen.dart';

// Create a new account.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  // Creates the account (Authentication) and the profile (Firestore).
  Future<void> signUp() async {
    // Stop if any field is invalid.
    if (!formKey.currentState!.validate()) return;

    String name = nameController.text.trim();
    String email = emailController.text.trim();

    try {
      // 1) Authentication: create the account (email + password).
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: email,
            password: passwordController.text,
          );

      // The unique ID Firebase gave this new user.
      String uid = userCredential.user!.uid;

      // 2) Firestore: save the profile in  users/{uid}.
      // set() with the UID as the document ID = exactly one profile per user.
      await FirebaseFirestore.instance.collection('users').doc(uid).set({
        'name': name,
        'email': email,
        'createdAt': FieldValue.serverTimestamp(), // time from Firebase's server
        // The settings: the frequency and the language chosen until now.
        'referenceHz': referenceHz,
        'language': appLanguage.value,
      });

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(tr(context, 'accountCreated'))),
      );

      // Go to the app and remove all previous screens.
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => MainScreen()),
        (route) => false,
      );
    } on FirebaseAuthException catch (e) {
      // Errors from Authentication.
      if (!mounted) return;
      String message;
      if (e.code == 'email-already-in-use') {
        message = tr(context, 'emailTaken');
      } else if (e.code == 'weak-password') {
        message = tr(context, 'passwordShort');
      } else if (e.code == 'invalid-email') {
        message = tr(context, 'enterValidEmail');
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
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.all(24),
        children: [
          SizedBox(height: 24),
          AppLogo(size: 64),
          SizedBox(height: 16),
          Text(
            tr(context, 'createAccount'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            tr(context, 'signUpSubtitle'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 28),

          Form(
            key: formKey,
            child: Column(
              children: [
                AppTextField(
                  label: tr(context, 'fullName'),
                  hint: tr(context, 'nameHint'),
                  icon: Icons.person_outline,
                  controller: nameController,
                  validator: (value) {
                    return checkName(context, value);
                  },
                ),
                SizedBox(height: 14),
                AppTextField(
                  label: tr(context, 'email'),
                  hint: 'name@example.com',
                  icon: Icons.email_outlined,
                  controller: emailController,
                  validator: (value) {
                    return checkEmail(context, value);
                  },
                ),
                SizedBox(height: 14),
                AppTextField(
                  label: tr(context, 'password'),
                  hint: tr(context, 'newPasswordHint'),
                  icon: Icons.lock_outline,
                  isPassword: true,
                  controller: passwordController,
                  validator: (value) {
                    return checkNewPassword(context, value);
                  },
                ),
                SizedBox(height: 14),
                AppTextField(
                  label: tr(context, 'confirmPassword'),
                  hint: tr(context, 'confirmHint'),
                  icon: Icons.lock_outline,
                  isPassword: true,
                  controller: confirmController,
                  validator: (value) {
                    // Must be the same as the password above.
                    if (value != passwordController.text) {
                      return tr(context, 'passwordsDontMatch');
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 24),

          PrimaryButton(
            label: tr(context, 'signUp'),
            icon: Icons.person_add_alt_1,
            onPressed: signUp,
          ),
          SizedBox(height: 12),
          TextLinkRow(
            text: tr(context, 'haveAccount'),
            linkText: tr(context, 'logIn'),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
          ),
        ],
      ),
    );
  }
}
