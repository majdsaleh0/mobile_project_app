import 'package:flutter/material.dart';
import '../data/app_texts.dart';

// The checks for the form fields, like the course's validator: each one
// returns the error to show under the field, or null when the value is
// fine.

String? checkName(BuildContext context, String? value) {
  if (value == null || value.trim().isEmpty) {
    return tr(context, 'enterName');
  }
  return null;
}

String? checkEmail(BuildContext context, String? value) {
  if (value == null || value.trim().isEmpty) {
    return tr(context, 'enterEmail');
  }
  if (!value.contains('@') || !value.contains('.')) {
    return tr(context, 'enterValidEmail');
  }
  return null;
}

// A new password (Sign up): at least 8 characters.
String? checkNewPassword(BuildContext context, String? value) {
  if (value == null || value.length < 8) {
    return tr(context, 'passwordShort');
  }
  return null;
}
