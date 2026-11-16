import 'package:flutter/material.dart';
import '../widgets/app_logo.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/text_link_row.dart';

// Log in with email and password.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
            'Welcome back',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            'Log in to keep your tuning and settings',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          SizedBox(height: 32),

          AppTextField(
            label: 'Email',
            hint: 'name@example.com',
            icon: Icons.email_outlined,
          ),
          SizedBox(height: 16),
          AppTextField(
            label: 'Password',
            hint: 'Your password',
            icon: Icons.lock_outline,
            isPassword: true,
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(onPressed: () {}, child: Text('Forgot password?')),
            ],
          ),
          SizedBox(height: 12),

          PrimaryButton(label: 'Log in', icon: Icons.login),
          SizedBox(height: 16),
          TextLinkRow(text: "Don't have an account?", linkText: 'Sign up'),
        ],
      ),
    );
  }
}
