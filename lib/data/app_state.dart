import 'package:flutter/material.dart';
import '../models/account.dart';

// What the app remembers while it is open. Nothing here is saved on the
// phone yet: closing the app forgets it. Saving comes in phase 3, with
// the database.

// The app's language: 'en' or 'ar'. A ValueNotifier holds a value and
// tells whoever listens when it changes: main.dart listens, and redraws
// the whole app in the new language.
ValueNotifier<String> appLanguage = ValueNotifier('en');

// The reference frequency every note is worked out from.
int referenceHz = 440;

// The accounts made with Sign up. One example account is ready, so the
// app can be tried right away: majd@example.com, password 12345678.
List<Account> accounts = [
  Account(name: 'Majd Saleh', email: 'majd@example.com', password: '12345678'),
];

// The account that is logged in, or null when nobody is.
Account? currentUser;
