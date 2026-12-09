import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_texts.dart';
import '../logic/validators.dart';
import '../models/account.dart';
import '../widgets/app_logo.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/text_link_row.dart';
import 'main_screen.dart';
import 'sign_up_screen.dart';

// Log in with email and password.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // The Form's key: through it we call validate() (like the course).
  final formKey = GlobalKey<FormState>();

  // Read what the user typed.
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  // Any email and password in the right format log in: a real email,
  // and a password of at least 8 characters. Checking them against saved
  // accounts comes with the database (phase 3).
  void logIn() {
    // Shows the errors under the fields, and stops, if something is wrong.
    if (!formKey.currentState!.validate()) {
      return;
    }

    String email = emailController.text.trim().toLowerCase();

    // An account made with Sign up keeps its name. Any other email gets a
    // new account, named after the part before the @ ("majd@..." -> "majd").
    Account? found;
    for (Account account in accounts) {
      if (account.email.toLowerCase() == email) {
        found = account;
      }
    }
    if (found == null) {
      found = Account(
        name: email.split('@').first,
        email: email,
        password: passwordController.text,
      );
      accounts.add(found);
    }
    currentUser = found;

    // Go to the app and remove the welcome and log in screens, so the
    // back button does not return to them.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => MainScreen()),
      (route) => false,
    );
  }

  void showForgotPassword() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(tr(context, 'forgotPassword')),
          content: Text(tr(context, 'forgotPasswordText')),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(tr(context, 'ok')),
            ),
          ],
        );
      },
    );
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
                    // The password format: at least 8 characters.
                    return checkNewPassword(context, value);
                  },
                ),
              ],
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: showForgotPassword,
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
