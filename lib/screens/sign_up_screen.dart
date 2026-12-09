import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_texts.dart';
import '../logic/validators.dart';
import '../models/account.dart';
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

  // True when the email already belongs to an account.
  bool emailTaken = false;

  void signUp() {
    setState(() {
      emailTaken = false;
    });

    if (!formKey.currentState!.validate()) {
      return;
    }

    // One account per email.
    String email = emailController.text.trim().toLowerCase();
    for (Account account in accounts) {
      if (account.email.toLowerCase() == email) {
        setState(() {
          emailTaken = true;
        });
        return;
      }
    }

    // Make the account, log in with it, and go to the app.
    Account newAccount = Account(
      name: nameController.text.trim(),
      email: email,
      password: passwordController.text,
    );
    accounts.add(newAccount);
    currentUser = newAccount;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => MainScreen()),
      (route) => false,
    );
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

          // Only shown when the email already has an account.
          if (emailTaken)
            Container(
              padding: EdgeInsets.only(top: 12),
              child: Text(
                tr(context, 'emailTaken'),
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.redAccent),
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
