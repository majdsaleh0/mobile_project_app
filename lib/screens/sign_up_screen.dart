import 'package:flutter/material.dart';
import '../widgets/app_logo.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/text_link_row.dart';

// Create a new account.
class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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
            'Create your account',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            'Save your tuning and language on your account',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 28),

          AppTextField(
            label: 'Full name',
            hint: 'Your name',
            icon: Icons.person_outline,
          ),
          SizedBox(height: 14),
          AppTextField(
            label: 'Email',
            hint: 'name@example.com',
            icon: Icons.email_outlined,
          ),
          SizedBox(height: 14),
          AppTextField(
            label: 'Password',
            hint: 'At least 8 characters',
            icon: Icons.lock_outline,
            isPassword: true,
          ),
          SizedBox(height: 14),
          AppTextField(
            label: 'Confirm password',
            hint: 'Type it again',
            icon: Icons.lock_outline,
            isPassword: true,
          ),
          SizedBox(height: 24),

          PrimaryButton(label: 'Sign up', icon: Icons.person_add_alt_1),
          SizedBox(height: 12),
          TextLinkRow(text: 'Already have an account?', linkText: 'Log in'),
        ],
      ),
    );
  }
}
