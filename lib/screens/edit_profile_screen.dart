import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../data/app_texts.dart';
import '../logic/validators.dart';
import '../models/account.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';

// Change the name and email of the logged-in account.
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final formKey = GlobalKey<FormState>();

  // Start with the account's name and email already in the boxes.
  TextEditingController nameController = TextEditingController(
    text: currentUser?.name,
  );
  TextEditingController emailController = TextEditingController(
    text: currentUser?.email,
  );

  bool emailTaken = false;

  void save() {
    setState(() {
      emailTaken = false;
    });

    if (!formKey.currentState!.validate()) {
      return;
    }

    // The new email must not belong to another account.
    String email = emailController.text.trim().toLowerCase();
    for (Account account in accounts) {
      if (account != currentUser && account.email.toLowerCase() == email) {
        setState(() {
          emailTaken = true;
        });
        return;
      }
    }

    currentUser!.name = nameController.text.trim();
    currentUser!.email = email;
    Navigator.pop(context); // back to the profile
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(tr(context, 'editProfile'))),
      body: ListView(
        padding: EdgeInsets.all(24),
        children: [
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
              ],
            ),
          ),
          if (emailTaken)
            Container(
              padding: EdgeInsets.only(top: 12),
              child: Text(
                tr(context, 'emailTaken'),
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.redAccent),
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
