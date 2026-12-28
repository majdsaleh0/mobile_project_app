import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../data/app_texts.dart';
import '../logic/validators.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';

// Forgot password: Firebase sends an email with a link to choose a new
// password. Opened from the "Forgot password?" button on Log in.
class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  // Key used to validate the form.
  final formKey = GlobalKey<FormState>();

  // Controller to read the email the user types.
  TextEditingController emailController = TextEditingController();

  // Sends a "reset your password" email to the user.
  Future<void> resetPassword() async {
    // Stop if the email field is invalid.
    if (!formKey.currentState!.validate()) return;

    try {
      // Firebase sends an email with a link to choose a new password.
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );

      if (!mounted) return;
      // For security, Firebase does not tell us whether the email exists,
      // so we show the same message in all cases.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(tr(context, 'resetLinkSent'))),
      );

      Navigator.pop(context); // Go back to the Log in screen.
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;
      String message;
      if (e.code == 'invalid-email') {
        message = tr(context, 'enterValidEmail');
      } else {
        message = '${tr(context, 'error')}: ${e.message}';
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
  }

  @override
  void dispose() {
    // Free the controller when the screen is closed.
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'resetPassword'))),
      body: ListView(
        padding: EdgeInsets.all(24),
        children: [
          Text(
            tr(context, 'resetPasswordText'),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 20),

          Form(
            key: formKey,
            child: AppTextField(
              label: tr(context, 'email'),
              hint: 'name@example.com',
              icon: Icons.email_outlined,
              controller: emailController,
              validator: (value) {
                return checkEmail(context, value);
              },
            ),
          ),
          SizedBox(height: 24),

          PrimaryButton(
            label: tr(context, 'sendResetLink'),
            icon: Icons.send,
            onPressed: resetPassword,
          ),
        ],
      ),
    );
  }
}
