import 'package:flutter/material.dart';
import '../models/note_reading.dart';
import 'app_data.dart';

// Every text in the app, in English and Arabic.
//
// tr(context, 'logIn') gives the text in the language the app shows now.
// It reads the language from the app (Localizations), so when the
// language changes, every screen that uses tr() redraws by itself.
String tr(BuildContext context, String key) {
  String language = Localizations.localeOf(context).languageCode;
  return appTexts[key]![language]!;
}

// Whether the app is showing Arabic right now.
bool isArabic(BuildContext context) {
  return Localizations.localeOf(context).languageCode == 'ar';
}

// A note and its octave in the app's language: Arabic letters in Arabic,
// the same names in Latin letters in English ("Sol nos bmol Karar").
String noteName(BuildContext context, NoteReading reading) {
  if (isArabic(context)) {
    return '${reading.note.arabicName} ${arabicOctaveNames[reading.octave]}';
  }
  return '${reading.note.latinName} ${octaveNames[reading.octave]}';
}

// Only the note, without its octave, in the app's language ("Sol nos bmol").
String shortNoteName(BuildContext context, NoteReading reading) {
  if (isArabic(context)) {
    return reading.note.arabicName;
  }
  return reading.note.latinName;
}

// An octave's name in the app's language.
String octaveName(BuildContext context, int octave) {
  if (isArabic(context)) {
    return arabicOctaveNames[octave];
  }
  return octaveNames[octave];
}

final Map<String, Map<String, String>> appTexts = {
  // ─── Shared ─────────────────────────────────────────────
  'save': {'en': 'Save', 'ar': 'حفظ'},

  // ─── Welcome ────────────────────────────────────────────
  'welcomeTo': {'en': 'Welcome to', 'ar': 'أهلاً بك في'},
  'welcomeText': {
    'en':
        'The tuner made for the oud and the voice. Play a string or sing a '
        'note, and Alsamee tells you the note in its Arabic name and how '
        'close you are to it.',
    'ar':
        'السميع يساعدك على ضبط عودك وصوتك. اعزف وتراً أو غنِّ نغمة، '
        'فيخبرك باسم النغمة العربي ومدى قربك منها.',
  },
  'feature1': {
    'en': 'Arabic note names, quarter tones included',
    'ar': 'أسماء النغمات العربية، مع أرباع الصوت',
  },
  'feature2': {
    'en': 'Always the right octave: Karar or Jawab',
    'ar': 'الأوكتاف الصحيح دائماً: قرار أو جواب',
  },
  'feature3': {
    'en': 'Any tuning: 440, 415, 392 Hz or your own',
    'ar': 'أي دوزان: 440 أو 415 أو 392 Hz أو دوزانك الخاص',
  },
  'chooseLanguage': {'en': 'Choose your language', 'ar': 'اختر لغتك'},
  'getStarted': {'en': 'Get started', 'ar': 'ابدأ'},

  // ─── Log in ─────────────────────────────────────────────
  'welcomeBack': {'en': 'Welcome back', 'ar': 'أهلاً بعودتك'},
  'loginSubtitle': {
    'en': 'Log in to keep your tuning and settings',
    'ar': 'سجّل الدخول لتحتفظ بدوزانك وإعداداتك',
  },
  'email': {'en': 'Email', 'ar': 'البريد الإلكتروني'},
  'password': {'en': 'Password', 'ar': 'كلمة المرور'},
  'passwordHint': {'en': 'Your password', 'ar': 'كلمة المرور الخاصة بك'},
  'forgotPassword': {'en': 'Forgot password?', 'ar': 'نسيت كلمة المرور؟'},
  'resetPassword': {'en': 'Reset password', 'ar': 'إعادة تعيين كلمة المرور'},
  'resetPasswordText': {
    'en':
        'Enter your email and we will send you a link to reset your '
        'password.',
    'ar': 'أدخل بريدك الإلكتروني وسنرسل لك رابطاً لإعادة تعيين كلمة المرور.',
  },
  'sendResetLink': {'en': 'Send reset link', 'ar': 'إرسال رابط إعادة التعيين'},
  'resetLinkSent': {
    'en':
        'If this email is registered, a reset link has been sent. Check '
        'your inbox (and spam folder).',
    'ar':
        'إذا كان هذا البريد مسجلاً فقد أُرسل رابط إعادة التعيين. تحقق من '
        'بريدك الوارد (ومجلد الرسائل غير المرغوب فيها).',
  },
  'logIn': {'en': 'Log in', 'ar': 'تسجيل الدخول'},
  'noAccount': {'en': "Don't have an account?", 'ar': 'ليس لديك حساب؟'},
  'signUp': {'en': 'Sign up', 'ar': 'إنشاء حساب'},

  // ─── Sign up ────────────────────────────────────────────
  'createAccount': {'en': 'Create your account', 'ar': 'أنشئ حسابك'},
  'signUpSubtitle': {
    'en': 'Save your tuning and language on your account',
    'ar': 'احفظ دوزانك ولغتك في حسابك',
  },
  'fullName': {'en': 'Full name', 'ar': 'الاسم الكامل'},
  'nameHint': {'en': 'Your name', 'ar': 'اسمك'},
  'newPasswordHint': {'en': 'At least 8 characters', 'ar': '8 أحرف على الأقل'},
  'confirmPassword': {'en': 'Confirm password', 'ar': 'تأكيد كلمة المرور'},
  'confirmHint': {'en': 'Type it again', 'ar': 'اكتبها مرة أخرى'},
  'haveAccount': {'en': 'Already have an account?', 'ar': 'لديك حساب بالفعل؟'},
  'emailTaken': {
    'en': 'This email already has an account',
    'ar': 'هذا البريد الإلكتروني لديه حساب بالفعل',
  },
  'accountCreated': {
    'en': 'Account created successfully',
    'ar': 'تم إنشاء الحساب بنجاح',
  },
  'error': {'en': 'Error', 'ar': 'خطأ'},
  'wrongEmailOrPassword': {
    'en': 'Incorrect email or password',
    'ar': 'البريد الإلكتروني أو كلمة المرور غير صحيحة',
  },
  'tooManyAttempts': {
    'en': 'Too many attempts. Please try again later',
    'ar': 'محاولات كثيرة. حاول مرة أخرى لاحقاً',
  },
  'databaseError': {'en': 'Database error', 'ar': 'خطأ في قاعدة البيانات'},

  // ─── Form checks ────────────────────────────────────────
  'enterName': {'en': 'Please enter your name', 'ar': 'يُرجى إدخال اسمك'},
  'enterEmail': {
    'en': 'Please enter your email',
    'ar': 'يُرجى إدخال البريد الإلكتروني',
  },
  'enterValidEmail': {
    'en': 'Please enter a valid email',
    'ar': 'يُرجى إدخال بريد إلكتروني صحيح',
  },
  'enterPassword': {
    'en': 'Please enter your password',
    'ar': 'يُرجى إدخال كلمة المرور',
  },
  'passwordShort': {
    'en': 'The password needs at least 8 characters',
    'ar': 'كلمة المرور يجب أن تكون 8 أحرف على الأقل',
  },
  'passwordsDontMatch': {
    'en': "The passwords don't match",
    'ar': 'كلمتا المرور غير متطابقتين',
  },

  // ─── Home (the tuner) ───────────────────────────────────
  'home': {'en': 'Home', 'ar': 'الرئيسية'},
  'tuningWheel': {'en': 'Tuning wheel', 'ar': 'عجلة الترنم'},
  'reference': {'en': 'Reference', 'ar': 'المرجع'},
  'tapToStart': {'en': 'Tap "Start listening"', 'ar': 'اضغط «بدء الاستماع»'},
  'listening': {'en': 'Listening...', 'ar': 'جارٍ الاستماع...'},
  'inTune': {'en': 'In tune ✓', 'ar': 'في الترنم ✓'},
  'sharp': {'en': 'Sharp', 'ar': 'حاد'},
  'flat': {'en': 'Flat', 'ar': 'منخفض'},
  'cents': {'en': 'cents', 'ar': 'سنت'},
  'flatSign': {'en': 'Flat ♭', 'ar': 'منخفض ♭'},
  'sharpSign': {'en': 'Sharp ♯', 'ar': 'حاد ♯'},
  'startListening': {'en': 'Start listening', 'ar': 'بدء الاستماع'},
  'stopListening': {'en': 'Stop listening', 'ar': 'إيقاف الاستماع'},
  'startQuiz': {'en': 'Start quiz', 'ar': 'بدء الاختبار'},
  'micRefused': {
    'en': 'Please allow access to the microphone',
    'ar': 'يُرجى السماح بالوصول إلى الميكروفون',
  },

  // ─── Profile ────────────────────────────────────────────
  'profile': {'en': 'Profile', 'ar': 'الملف الشخصي'},
  'passwordLinkSent': {
    'en':
        'We sent a link to your email to change your password. Check your '
        'inbox (and spam folder).',
    'ar':
        'أرسلنا رابطاً إلى بريدك الإلكتروني لتغيير كلمة المرور. تحقق من '
        'بريدك الوارد (ومجلد الرسائل غير المرغوب فيها).',
  },
  'loadingProfile': {
    'en': 'Loading profile...',
    'ar': 'جارٍ تحميل الملف الشخصي...',
  },
  'welcome': {'en': 'Welcome!', 'ar': 'أهلاً بك!'},
  'mySettings': {'en': 'My settings', 'ar': 'إعداداتي'},
  'tuningFrequency': {'en': 'Tuning frequency', 'ar': 'تردد الدوزان'},
  'language': {'en': 'Language', 'ar': 'اللغة'},
  'languageName': {'en': 'English', 'ar': 'العربية'},
  'account': {'en': 'Account', 'ar': 'الحساب'},
  'editProfile': {'en': 'Edit profile', 'ar': 'تعديل الملف الشخصي'},
  'changePassword': {'en': 'Change password', 'ar': 'تغيير كلمة المرور'},
  'logOut': {'en': 'Log out', 'ar': 'تسجيل الخروج'},

  // ─── Tuning frequency ───────────────────────────────────
  'chooseReference': {
    'en': 'Choose the reference frequency for tuning',
    'ar': 'اختر تردد الدوزان المرجعي للترنم',
  },
  'lowTuning': {'en': 'Low tuning — old', 'ar': 'دوزان منخفض — قديم'},
  'baroqueTuning': {
    'en': 'Baroque tuning — common on the oud',
    'ar': 'دوزان الباروك — شائع في العود',
  },
  'modernTuning': {
    'en': 'Modern tuning — the international standard',
    'ar': 'الدوزان الحديث — المعيار الدولي',
  },
  'referenceNote': {
    'en': 'The frequency you choose affects every note the tuner shows',
    'ar': 'يؤثر اختيار التردد على جميع النوتات المعروضة في الترنم',
  },

  // ─── Quiz ───────────────────────────────────────────────
  'quiz': {'en': 'Quiz', 'ar': 'الاختبار'},
  'quizIntro': {
    'en':
        'Sing or play for 10 seconds. Alsamee listens to every note and '
        'gives you a score out of 10 for how close your notes are.',
    'ar':
        'غنِّ أو اعزف لمدة 10 ثوانٍ. يستمع السميع إلى كل نغمة ويعطيك علامة '
        'من 10 على مدى قرب نغماتك.',
  },
  'startTheQuiz': {'en': 'Start the quiz', 'ar': 'ابدأ الاختبار'},
  'stop': {'en': 'Stop', 'ar': 'إيقاف'},
  'tryAgain': {'en': 'Try again', 'ar': 'حاول مرة أخرى'},
  'secondsLeft': {'en': 'seconds left', 'ar': 'ثانية متبقية'},
  'yourScore': {'en': 'Your score', 'ar': 'نتيجتك'},
  'averageDistance': {'en': 'Average distance', 'ar': 'متوسط البعد'},
  'noNotesHeard': {
    'en': 'No note was heard. Try again closer to the microphone.',
    'ar': 'لم تُسمع أي نغمة. حاول مرة أخرى قريباً من الميكروفون.',
  },
  'scorePerfect': {'en': 'Perfect!', 'ar': 'ممتاز!'},
  'scoreGreat': {'en': 'Great job!', 'ar': 'أحسنت!'},
  'scoreGood': {'en': 'Good, keep practising', 'ar': 'جيد، واصل التمرين'},
  'scoreLow': {'en': 'Keep practising', 'ar': 'واصل التمرين'},
  'scoreSaved': {'en': 'Your score was saved', 'ar': 'تم حفظ نتيجتك'},

  // ─── My quiz scores ─────────────────────────────────────
  'myScores': {'en': 'My quiz scores', 'ar': 'نتائج اختباراتي'},
  'noScoresYet': {
    'en': 'No scores yet. Take the quiz to add one.',
    'ar': 'لا توجد نتائج بعد. قم بالاختبار لإضافة نتيجة.',
  },
};
