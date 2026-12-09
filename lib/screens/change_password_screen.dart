import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_texts.dart';
import '../logic/validators.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';

// Change the password of the logged-in account.
class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final formKey = GlobalKey<FormState>();

  TextEditingController currentController = TextEditingController();
  TextEditingController newController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  void save() {
    if (!formKey.currentState!.validate()) {
      return;
    }
    currentUser!.password = newController.text;
    Navigator.pop(context); // back to the profile
  }

  @override
  void dispose() {
    currentController.dispose();
    newController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'changePassword'))),
      body: ListView(
        padding: EdgeInsets.all(24),
        children: [
          Form(
            key: formKey,
            child: Column(
              children: [
                AppTextField(
                  label: tr(context, 'currentPassword'),
                  hint: tr(context, 'passwordHint'),
                  icon: Icons.lock_outline,
                  isPassword: true,
                  controller: currentController,
                  validator: (value) {
                    if (value != currentUser?.password) {
                      return tr(context, 'wrongCurrentPassword');
                    }
                    return null;
                  },
                ),
                SizedBox(height: 14),
                AppTextField(
                  label: tr(context, 'newPassword'),
                  hint: tr(context, 'newPasswordHint'),
                  icon: Icons.lock_outline,
                  isPassword: true,
                  controller: newController,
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
                    if (value != newController.text) {
                      return tr(context, 'passwordsDontMatch');
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          SizedBox(height: 28),
          PrimaryButton(
            label: tr(context, 'save'),
            icon: Icons.check,
            onPressed: save,
          ),
        ],
      ),
    );
  }
}
