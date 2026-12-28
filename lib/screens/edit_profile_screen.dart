import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../data/app_texts.dart';
import '../logic/validators.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';

// Change the name of the logged-in account (saved in Firestore).
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final formKey = GlobalKey<FormState>();

  TextEditingController nameController = TextEditingController();

  // The signed-in user, and their profile document:  users/{uid}
  final User user = FirebaseAuth.instance.currentUser!;
  late final DocumentReference<Map<String, dynamic>> userDoc;

  @override
  void initState() {
    super.initState();
    userDoc = FirebaseFirestore.instance.collection('users').doc(user.uid);
    loadName();
  }

  // READ ONCE: start with the saved name already in the box.
  Future<void> loadName() async {
    DocumentSnapshot<Map<String, dynamic>> snapshot = await userDoc.get();
    if (!mounted) return;
    if (snapshot.exists) {
      nameController.text = snapshot.data()!['name'];
    }
  }

  // UPDATE: change only the 'name' field of the profile.
  Future<void> save() async {
    if (!formKey.currentState!.validate()) return;

    try {
      await userDoc.update({'name': nameController.text.trim()});
      if (!mounted) return;
      Navigator.pop(context); // back to the profile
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
            child: AppTextField(
              label: tr(context, 'fullName'),
              hint: tr(context, 'nameHint'),
              icon: Icons.person_outline,
              controller: nameController,
              validator: (value) {
                return checkName(context, value);
              },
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
