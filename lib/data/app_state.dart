import 'package:flutter/material.dart';

// What the app remembers while it is open. The accounts and profiles are
// saved in Firebase (Authentication and Firestore), not here.

// The app's language: 'en' or 'ar'. A ValueNotifier holds a value and
// tells whoever listens when it changes: main.dart listens, and redraws
// the whole app in the new language.
ValueNotifier<String> appLanguage = ValueNotifier('en');

// The reference frequency every note is worked out from.
int referenceHz = 440;
