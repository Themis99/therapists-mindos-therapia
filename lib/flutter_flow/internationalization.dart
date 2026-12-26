import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['el', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? elText = '',
    String? enText = '',
  }) =>
      [elText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // profilePage
  {
    'ghjivolb': {
      'el': 'Προεπισκόπιση προφίλ',
      'en': 'Profile preview',
    },
    'wanis78w': {
      'el': 'Επεξεργασία προφίλ',
      'en': 'Edit profile',
    },
    '31gtlurx': {
      'el':
          'Δεν μπορείτε να συμμετάσχετε στον αλγόριθμο αντιστοίχισης με θεραπευόμενους για τους ακόλουθους λόγους:',
      'en':
          'You cannot participate in the patient matching algorithm for the following reasons:',
    },
    'j372hb6p': {
      'el': 'Οι αλλαγές σας αναμένουν έγκριση',
      'en': 'Your changes are awaiting approval.',
    },
    'termitde': {
      'el': 'Οι αλλαγές σας έχουν απορριφθεί',
      'en': 'Your changes have been rejected.',
    },
    'dprl5hpo': {
      'el': 'Το προφίλ σας έχει εγκριθεί',
      'en': 'Your profile has been approved.',
    },
    'zi1dsv51': {
      'el': 'Αναμένετε έγκριση',
      'en': 'Awaiting approval',
    },
    'svfky94v': {
      'el': 'Το προφίλ σας έχει απορριφθεί',
      'en': 'Your profile has been rejected.',
    },
    'lkkme57t': {
      'el': ' ',
      'en': '',
    },
    'ysh9ezss': {
      'el': 'The name of him',
      'en': 'His name',
    },
    'tjcyf0hs': {
      'el': 'Εκπαίδευση',
      'en': 'Education',
    },
    'rcyft1my': {
      'el': 'Πανεπιστημιακή εκπαίδευση',
      'en': 'University education',
    },
    '81l0vmrh': {
      'el': 'Μεταπτυχιακά / Ειδικεύσεις',
      'en': 'Postgraduate / Specializations',
    },
    'l0caszua': {
      'el': 'Διδακτορικό',
      'en': 'Doctorate',
    },
    'u848zvsh': {
      'el': 'Σχετικά με μένα',
      'en': 'About me',
    },
    'v2n5hgmv': {
      'el': 'Τι να περιμένεις από μένα:',
      'en': 'What to expect from me:',
    },
    'b6434p9x': {
      'el': 'Τομείς εξειδίκευσης',
      'en': 'Areas of expertise',
    },
    'wu3dn3kh': {
      'el': 'Θεραπευτικές μέθοδοι',
      'en': 'Therapeutic methods',
    },
    'kx2jzpzz': {
      'el': 'Ηλικίες',
      'en': 'Ages',
    },
    'dokdlrhh': {
      'el': 'Συνεργασίες με:',
      'en': 'Collaborations with:',
    },
    '64hjp92u': {
      'el': 'Πιστοποιήσεις',
      'en': 'Certifications',
    },
    'm8javlfe': {
      'el': 'Πληροφορίες',
      'en': 'Information',
    },
    'nxrgvcxm': {
      'el': 'Χώρα',
      'en': 'Country',
    },
    'y4ph4o3u': {
      'el': 'Τηλέφωνο',
      'en': 'Phone',
    },
    'j3v5t85p': {
      'el': 'Γλώσσες',
      'en': 'Languages',
    },
    'gtjyexws': {
      'el': 'Αριθμός αδείας',
      'en': 'License number',
    },
    'vr3me2yr': {
      'el': ' ',
      'en': '',
    },
    '0i4al7by': {
      'el': ' ',
      'en': '',
    },
    '1wjt7fpj': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // login
  {
    'pr6vgoot': {
      'el': 'Mindos - Therapia Πλατφόρμα θεραπευτή',
      'en': 'Mindos - Therapia Therapist Platform',
    },
    'yomuk5lm': {
      'el':
          'Το πρόγραμμά σου, οι θεραπευόμενοί σου και η πορεία της δουλειάς σου, σε ένα μέρος.',
      'en':
          'Your schedule, your clients, and your work progress, all in one place.',
    },
    'wfpxs392': {
      'el': '',
      'en': '',
    },
    '36gz4uco': {
      'el': 'Search...',
      'en': '',
    },
    'zfrsbt3d': {
      'el': 'EL-Ελληνικά',
      'en': 'GR-Greek',
    },
    'dazrs8kl': {
      'el': 'ΕΝ-English',
      'en': 'ΕΝ-English',
    },
    '0wc66tpx': {
      'el': 'Συνδέσου για να συνεχίσεις',
      'en': 'Log in to continue',
    },
    'iif0eu68': {
      'el': 'Email',
      'en': 'E-mail',
    },
    'dihqwlh7': {
      'el': 'Η διέυθυνση email σου',
      'en': 'Your email address',
    },
    '2ounj0pd': {
      'el': 'Το Email είναι απαραιτητό',
      'en': 'Email is required',
    },
    'z1p83yvm': {
      'el': 'Μη έγγυρη διέυθυνση Email',
      'en': 'Invalid Email Address',
    },
    'qfcx62k0': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'naxd2xar': {
      'el': 'Κωδικός πρόσβασης',
      'en': 'Password',
    },
    '9hncxk1x': {
      'el': 'O κωδικός πρόσβασης σου',
      'en': 'Your password',
    },
    '8ham51xx': {
      'el': 'Ο κωδικός πρόσβασης είναι απαραίτητος',
      'en': 'Password is required.',
    },
    '3wo8194r': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'crxhsqkb': {
      'el': 'Σύνδεση',
      'en': 'Login',
    },
    'opzz0m3i': {
      'el': 'Ξέχασα τον κωδικό?',
      'en': 'Forgot my password?',
    },
    'pfnbm5ex': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // verifyEmail
  {
    '4m1kdpd8': {
      'el': 'MindOs-Therapia\nΠλατφόρμα θεραπευτή',
      'en': 'MindOs-Therapia\nTherapist Platform',
    },
    'vwlxjqrr': {
      'el': 'Επιβεβαίωση Email',
      'en': 'Email Confirmation',
    },
    '5v42yuh6': {
      'el':
          'Σας αποστείλαμε έναν κωδικό επαλήθευσης στο email σας. Παρακαλούμε ελέγξτε τα Εισερχόμενα καθώς και τον φάκελο Ανεπιθύμητης Αλληλογραφίας (Spam).',
      'en':
          'We have sent you a verification code to your email. Please check your Inbox and Spam folder.',
    },
    'obud7q6c': {
      'el': 'OTP password is required',
      'en': 'OTP password is required',
    },
    '5k6kwwsv': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'tbqgg4m4': {
      'el': 'Επιβεβαίωσε το Email μου',
      'en': 'Confirm my Email',
    },
    'd8p3fem8': {
      'el': 'Επαναποστολή OTP',
      'en': 'Resend OTP',
    },
    'bgox699y': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // forgotPasswordRequest
  {
    'ysfetfdt': {
      'el': 'MindOs-Therapia\nΠλατφόρμα θεραπευτή',
      'en': 'MindOs-Therapia\nTherapist Platform',
    },
    'kc06qty6': {
      'el': 'Ξέχασα τον κωδικό πρόσβασης μου',
      'en': 'I forgot my password.',
    },
    'ydc7j4yf': {
      'el':
          'Παρακαλώ εισάγετε τη διεύθυνση email που χρησιμοποιήσατε για τη δημιουργία του λογαριασμού σας. Θα σας στείλουμε έναν σύνδεσμο για επαναφορά του κωδικού πρόσβασής σας.',
      'en':
          'Please enter the email address you used to create your account. We will send you a link to reset your password.',
    },
    'q8mo3qut': {
      'el': 'Η διέυθυνση email σου',
      'en': 'Your email address',
    },
    '4r40mj54': {
      'el': 'Το Email είναι απαραίτητο',
      'en': 'Email is required',
    },
    'kptp8jgi': {
      'el': 'Μη έγγυρη διέυθυνση Email',
      'en': 'Invalid Email Address',
    },
    'bqhdl667': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'iaqzrozx': {
      'el': 'Συνέχεια',
      'en': 'Continuity',
    },
    '6eeh0dr0': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // forgotPasswordVerifyOTP
  {
    'c5jd3uqq': {
      'el': 'MindOs-Therapia\nΠλατφόρμα θεραπευτή',
      'en': 'MindOs-Therapia\nTherapist Platform',
    },
    'd3o8y20o': {
      'el': 'Επιβεβαίωση email',
      'en': 'Email confirmation',
    },
    '84veb4qu': {
      'el':
          'Σας αποστείλαμε έναν κωδικό επαλήθευσης στο email σας. Παρακαλούμε ελέγξτε τα Εισερχόμενα καθώς και τον φάκελο Ανεπιθύμητης Αλληλογραφίας (Spam).',
      'en':
          'We have sent you a verification code to your email. Please check your Inbox and Spam folder.',
    },
    'wgvipvg0': {
      'el': 'Ο κωδικός OTP είναι απαραίτητος',
      'en': 'OTP code is required',
    },
    '545j9kcn': {
      'el': 'Επιβεβαίωση',
      'en': 'Confirmation',
    },
    'm15kum5v': {
      'el': 'Επαναποστολή OTP',
      'en': 'Resend OTP',
    },
    'br1psage': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // forgotPassword
  {
    'np23nsvw': {
      'el': 'Καλωσήρθες στη\nMindOs -\nTherapia',
      'en': 'Welcome to MindOs - Therapia',
    },
    'paez9ib3': {
      'el': 'Δημιουργήστε έναν νέο \nκωδικό πρόσβασης:',
      'en': 'Create a new \npassword:',
    },
    '9i9nq0x4': {
      'el': 'Νέος κωδικός πρόσβασης',
      'en': 'New password',
    },
    'xpjregzf': {
      'el': 'Ο νέος κωδικός πρόσβασης είναι απαραίτητος',
      'en': 'New password is required',
    },
    'v60k7yo0': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    '4bwh72gg': {
      'el': '',
      'en': '',
    },
    'hy9vwttx': {
      'el': 'Νέος κωδικός πρόσβασης ξανά',
      'en': 'New password again',
    },
    'bj17gm16': {
      'el': 'Ο νέος κωδικός πρόσβασης είναι απαραίτητος ξανά',
      'en': 'The new password is required again.',
    },
    'zeotgoip': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'm01j0szs': {
      'el': 'Ανανέωση κωδικού',
      'en': 'Password renewal',
    },
    'pcu2tj9w': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // Profession
  {
    '22yrsdr8': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    't429rnjq': {
      'el': 'Βήμα 2 από 11',
      'en': 'Step 2 of 11',
    },
    'yz99mqy7': {
      'el': 'Επάγγελμα',
      'en': 'Profession',
    },
    '8swb0pb8': {
      'el': 'Ψυχολόγος',
      'en': 'Psychologist',
    },
    'vj9vumr3': {
      'el': 'Ψυχίατρος',
      'en': 'Psychiatrist',
    },
    'e4k90y62': {
      'el': 'Ψυχοθεραπευτής',
      'en': 'Psychotherapist',
    },
    '1jw9bq6h': {
      'el': 'Σύμβουλος Ψυχικής Υγείας',
      'en': 'Mental Health Counselor',
    },
    'w6j7mmb2': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    '2giz52iv': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    't7mubfio': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // licenceNumber
  {
    'jkdjyqco': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    'bwqr7sob': {
      'el': 'Βήμα 4 από 11',
      'en': 'Step 4 of 11',
    },
    '0pvppy8n': {
      'el': 'Άδεια άσκησης επαγγέλματος',
      'en': 'License to practice a profession',
    },
    'mv8y6oad': {
      'el': 'Αριθμός άδειας ασκήσεως επαγγέλματος',
      'en': 'Professional license number',
    },
    'vsek5ex2': {
      'el': 'π.χ. 12345',
      'en': 'e.g. 12345',
    },
    'duix4are': {
      'el': 'Ο αιθμος αδειας είναι απαραίτητος',
      'en': 'The word \"adie\" is necessary.',
    },
    'fq7dut67': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'cjk3j9cz': {
      'el': 'Χώρα έκδοσης',
      'en': 'Country of issue',
    },
    'pu20tpre': {
      'el': 'Ελλάδα',
      'en': 'Greece',
    },
    'ljilxvcu': {
      'el': 'Έτος έκδοσης',
      'en': 'Year of publication',
    },
    '6j9mbbxg': {
      'el': '2026',
      'en': '2026',
    },
    'paxu6pn8': {
      'el': 'Search...',
      'en': 'Search...',
    },
    'h8p0lpa3': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'i940e03k': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'd49s515s': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // education
  {
    'lbev0625': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    'flb1a43h': {
      'el': 'Βήμα 3 από 11',
      'en': 'Step 3 of 11',
    },
    't3vxip2u': {
      'el': 'Εκπαίδευση',
      'en': 'Education',
    },
    'j7cvdexh': {
      'el': 'Τίτλος πτυχίου',
      'en': 'Degree title',
    },
    'xh7n5xvb': {
      'el': 'Όνομα πανεπιστημίου',
      'en': 'University name',
    },
    'xwh4y1gu': {
      'el': 'Το όνομα πανεπιστημίου είναι απαραίτητο',
      'en': 'University name is required',
    },
    'kesdqtsc': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'kg2m34q1': {
      'el': 'Μεταπτυχιακά / Ειδίκευση',
      'en': 'Postgraduate / Specialization',
    },
    'i6vxq83d': {
      'el': 'Όνομα μεταπτυχιακού / ειδίκευσης',
      'en': 'Name of postgraduate/specialization',
    },
    '5jhnsqih': {
      'el': 'Διδακτορικο (Προαιρετικά)',
      'en': 'Doctorate (Optional)',
    },
    '8t32u5kd': {
      'el': 'Τίτλος διδακτορικού',
      'en': 'Doctoral title',
    },
    'xly21r0x': {
      'el': 'Πιστοποιήσεις (Προαιρετικά)',
      'en': 'Certifications (Optional)',
    },
    'w850hsr5': {
      'el': 'Τιτλος πιστοποίησης',
      'en': 'Certification title',
    },
    '4gv6022b': {
      'el': 'Τιτλος πιστοποίησης',
      'en': 'Certification title',
    },
    'y0ucziu7': {
      'el': 'Τιτλος πιστοποίησης',
      'en': 'Certification title',
    },
    'kgxl7fbl': {
      'el': 'Τιτλος πιστοποίησης',
      'en': 'Certification title',
    },
    'vi1jbiv5': {
      'el': 'Τιτλος πιστοποίησης',
      'en': 'Certification title',
    },
    'gry46he4': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'ffvjsnja': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    '35yc6o79': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // therapeuticApproach
  {
    'qb3ytwtm': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    'sojm8rwv': {
      'el': 'Βήμα 5 από 11',
      'en': 'Step 5 of 11',
    },
    '6bskg5pp': {
      'el': 'Ποιές θεραπευτικές προσεγγίσεις εφαρμόζετε;',
      'en': 'What therapeutic approaches do you apply?',
    },
    'bmle5du4': {
      'el': 'CBT',
      'en': 'CBT',
    },
    'mm8h9ltu': {
      'el': 'REBT',
      'en': 'REBT',
    },
    '2pzdusss': {
      'el': 'ACT',
      'en': 'ACT',
    },
    '7rqkj3zl': {
      'el': 'DBT',
      'en': 'DBT',
    },
    'y8epr0xr': {
      'el': 'EMDR',
      'en': 'EMDR',
    },
    'zw0l3igj': {
      'el': 'Ψυχοδυναμική',
      'en': 'Psychodynamics',
    },
    'we3n7yao': {
      'el': 'Συστημική',
      'en': 'Systemic',
    },
    'bikdlmzc': {
      'el': 'Gestalt',
      'en': 'Gestalt',
    },
    'hhtoadok': {
      'el': 'Person-Centered',
      'en': 'Person-Centered',
    },
    '3bo3vbqb': {
      'el': 'Integrative',
      'en': 'Integrative',
    },
    'qubnev09': {
      'el': 'Mindfulness-Based',
      'en': 'Mindfulness-Based',
    },
    '62rppmcv': {
      'el': 'Ψυχανάλυση',
      'en': 'Psychoanalysis',
    },
    'kszpy5fo': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'j6twtzh2': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'qowh6gf4': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // therapyFields
  {
    'g51rv50j': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    'drvtmup6': {
      'el': 'Βήμα 6 από 11',
      'en': 'Step 6 of 11',
    },
    'mg2by3h2': {
      'el': 'Ποιές θεραπευτικές προσεγγίσεις εφαρμόζετε;',
      'en': 'What therapeutic approaches do you apply?',
    },
    '0t8x2q71': {
      'el': 'Άγχος',
      'en': 'Stress',
    },
    't4i997zb': {
      'el': 'Κατάθλιψη',
      'en': 'Depression',
    },
    '2y6hqrdu': {
      'el': 'PTSD',
      'en': 'PTSD',
    },
    'rtzzx5dp': {
      'el': 'OCD',
      'en': 'OCD',
    },
    'djc1fffv': {
      'el': 'Διπολική διαταραχή',
      'en': 'Bipolar disorder',
    },
    'o50bmuh6': {
      'el': 'Διαταραχές προσωπικότητας',
      'en': 'Personality disorders',
    },
    'i9gqk7xo': {
      'el': 'ADHD',
      'en': 'ADHD',
    },
    'z8hr2qf8': {
      'el': 'Πένθος',
      'en': 'Mourning',
    },
    'zinjwmih': {
      'el': 'Burnout',
      'en': 'Burnout',
    },
    'hzr1am2h': {
      'el': 'Αυτοεκτίμηση',
      'en': 'Self-esteem',
    },
    'udne9r7d': {
      'el': 'Διαχείριση θυμού',
      'en': 'Anger management',
    },
    'agut9l3t': {
      'el': 'Σχέσεις',
      'en': 'Relationships',
    },
    'mtvmejeg': {
      'el': 'Ζευγάρια',
      'en': 'Couples',
    },
    '26b1gl27': {
      'el': 'Οικογένεια',
      'en': 'Family',
    },
    '0csnqyho': {
      'el': 'Σεξουαλική υγεία',
      'en': 'Sexual health',
    },
    'yx0h5hxl': {
      'el': 'LGBTQ+',
      'en': 'LGBTQ+',
    },
    'p98i70vx': {
      'el': 'Χρήση ουσιών',
      'en': 'Substance use',
    },
    '443fr0pj': {
      'el': 'Διατροφικές διαταραχές',
      'en': 'Eating disorders',
    },
    'b8v64he2': {
      'el': 'Ψυχοογκολογία',
      'en': 'Psycho-oncology',
    },
    'zt1s5aqp': {
      'el': 'Χρόνιος πόνος',
      'en': 'Chronic pain',
    },
    'cvwiakdw': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'tycc6nh0': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'n93j5lep': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // teams
  {
    'cxz6umdy': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    'i8p5sysz': {
      'el': 'Βήμα 7 από 11',
      'en': 'Step 7 of 11',
    },
    'wcw4mqsy': {
      'el': 'Με ποιες ηλικίες εργάζεστε;',
      'en': 'What ages do you work with?',
    },
    'be86cs5w': {
      'el': 'Παιδιά',
      'en': 'Children',
    },
    'huuvv6lu': {
      'el': 'Έφηβοι',
      'en': 'Teenagers',
    },
    '8wib2zeq': {
      'el': 'Ενήλικες',
      'en': 'Adults',
    },
    'c9m6ad5b': {
      'el': 'DBT',
      'en': 'DBT',
    },
    'awiu160p': {
      'el': 'EMDR',
      'en': 'EMDR',
    },
    'dpoqn08t': {
      'el': 'Ηλικιωμένοι',
      'en': 'Elderly',
    },
    'd4lsamqn': {
      'el': 'Παρέχετε θεραπεία σε:',
      'en': 'Provide treatment to:',
    },
    'x9qrwao2': {
      'el': 'Άτομα ',
      'en': 'People',
    },
    '4dggiz1v': {
      'el': 'Ζευγάρια  ',
      'en': 'Couples',
    },
    '9fl8hjub': {
      'el': 'Οικογένειες ',
      'en': 'Families',
    },
    'id2whjdv': {
      'el': 'Ομάδες',
      'en': 'Groups',
    },
    'yjg0t4ss': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'jf0303us': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'd4f1eocm': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // PersonalData
  {
    '692hnn2p': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    'colgh8qp': {
      'el': 'Βήμα 1 από 11',
      'en': 'Step 1 of 11',
    },
    'y43tu50r': {
      'el': 'Προσωπικά στοιχεία',
      'en': 'Personal information',
    },
    'xvffnwpt': {
      'el': 'Όνομα',
      'en': 'Name',
    },
    'xtya63dt': {
      'el': 'π.χ. το όνομα σας',
      'en': 'e.g. your name',
    },
    'w9s2nay7': {
      'el': 'Το όνομα είναι απαραίτητο',
      'en': 'Name is required',
    },
    '0gtk46nl': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'zrbp95n6': {
      'el': 'Επίθετο',
      'en': 'Adjective',
    },
    'vebsd4mr': {
      'el': 'π.χ. το επίθετο σας',
      'en': 'e.g. your last name',
    },
    'jh54l3dv': {
      'el': 'Το επίθετο είναι απαραίτητο',
      'en': 'The adjective is required.',
    },
    '9o3nwwsj': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'g43r93sh': {
      'el': 'Ηλικία',
      'en': 'Age',
    },
    'bh4xdn2m': {
      'el': 'π.χ. 30',
      'en': 'e.g. 30',
    },
    'w0b2nfua': {
      'el': 'Η ηλικία είναι απαραίτητη',
      'en': 'Age is required',
    },
    '6kv0lbud': {
      'el': 'Η ηλικία πρέπει να είναι από 18 έως 65',
      'en': 'Age must be between 18 and 65',
    },
    '9axjla8d': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    '3jn9bilm': {
      'el': '18-65',
      'en': '18-65',
    },
    'wd3ppro3': {
      'el': 'Φύλο',
      'en': 'Sex',
    },
    'lp7zcsv5': {
      'el': 'Άντρας',
      'en': 'Man',
    },
    'xyqogeby': {
      'el': 'Γυναίκα',
      'en': 'Woman',
    },
    '2nkya1nl': {
      'el': 'Μη δυαδικό',
      'en': 'Non-binary',
    },
    'ly03vcwe': {
      'el': 'Χώρα',
      'en': 'Country',
    },
    'de6qc78s': {
      'el': 'Ελλάδα',
      'en': 'Greece',
    },
    '77ts5mng': {
      'el': 'Γλώσσες στις οποίες παρέχει θεραπεία',
      'en': 'Languages in which it provides treatment',
    },
    'btrap6qc': {
      'el': 'Ελληνικά',
      'en': 'Greek',
    },
    '5dcnul56': {
      'el': 'Αγγλικά',
      'en': 'English',
    },
    'mj1t29zu': {
      'el': 'Γερμανικά',
      'en': 'German',
    },
    '6234ult5': {
      'el': 'Γαλλικά',
      'en': 'French',
    },
    'tfby2w4c': {
      'el': 'Ισπανικά',
      'en': 'Spanish',
    },
    '4d7z2phb': {
      'el': 'Τηλέφωνο επικοινωνίας',
      'en': 'Contact telephone number',
    },
    '3649kjqz': {
      'el': 'GR',
      'en': 'GR',
    },
    'on110zut': {
      'el': 'GR',
      'en': 'GR',
    },
    'e9ps9fab': {
      'el': 'Search...',
      'en': 'Search...',
    },
    'nsygrum8': {
      'el': 'GR',
      'en': 'GR',
    },
    'vv26h9wo': {
      'el': 'EN',
      'en': 'EN',
    },
    'y49cxb3h': {
      'el': 'Η ηλικια ειναι απαραιτητή',
      'en': 'Age is required.',
    },
    'uoj4diwr': {
      'el': 'Μη έγγυρη τιμή ηλικίας',
      'en': 'Invalid age value',
    },
    '2k37xpf2': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'r65i7gfs': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'rme7emtk': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'es2xhoj4': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // bioNote
  {
    '40ysinc5': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    'abr2dr7z': {
      'el': 'Βήμα 8 από 11',
      'en': 'Step 8 of 11',
    },
    '8tqizqtd': {
      'el': 'Γράψτε μια σύντομη παρουσίαση',
      'en': 'Write a short presentation',
    },
    'hqht06hg': {
      'el': 'Γράψτε μια σύντομη παρουσίαση για εσάς...',
      'en': 'Write a short introduction about yourself...',
    },
    '27uwiqbm': {
      'el': '\"Παρακαλούμε γράψτε μια σύντομη παρουσίαση για να συνεχίσετε.',
      'en': '\"Please write a short introduction to continue.\"',
    },
    'wce0kuuf': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    '4ea8r6zz': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    '2d80c1fv': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'se3mkx0i': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // expectationNote
  {
    'dz4ae58n': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    '4pcajp67': {
      'el': 'Βήμα 9 από 11',
      'en': 'Step 9 of 11',
    },
    '54vuhcxw': {
      'el': 'Τι μπορούν να περιμένουν οι θεραπευόμενοι από εσάς;',
      'en': 'What can patients expect from you?',
    },
    'mkspthey': {
      'el': 'Γράψτε τι μπορούν να περιμένουν οι θεραπευόμενοι από εσάς;',
      'en': 'Write what can patients expect from you?',
    },
    '01mpoquq': {
      'el': 'Παρακαλώ, συμπληρώστε τι να περιμένουν οι θεραπευόμενοι.',
      'en': 'Please fill in what patients should expect.',
    },
    'hzs2ps0a': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'ji6u2t58': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'rvn3iv3l': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'stsgzeuh': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // accountSettingsPage
  {
    '3dcldyj7': {
      'el': 'Ρυθμίσεις λογαριασμού',
      'en': 'Account settings',
    },
    'bcsugrk6': {
      'el': 'Αλλαγή Email',
      'en': 'Change Email',
    },
    'u8velgkz': {
      'el': 'Τρέχον:',
      'en': 'Current:',
    },
    'skqscv0u': {
      'el': 'Νέο Email',
      'en': 'New Email',
    },
    'mhm3qls9': {
      'el': 'Εισάγετε νέα διέυθυνση Email',
      'en': 'Enter new Email address',
    },
    '9t0v00b9': {
      'el': 'Το νέο email είναι απαραίτητο',
      'en': 'New email is required',
    },
    'q6l7dz8q': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    '9538r9an': {
      'el': 'Αλλαγή Email',
      'en': 'Change Email',
    },
    'f1prvn1u': {
      'el': 'Αλλαγή κωδικού πρόσβασης',
      'en': 'Change password',
    },
    'no0xp883': {
      'el': 'Τρέχον κωδικός πρόσβασης',
      'en': 'Current password',
    },
    '5h8bqytr': {
      'el': 'Παλιός κωδικός πρόσβασης',
      'en': 'Old password',
    },
    'dze4hplb': {
      'el': 'Ο παλιός κωδικός πρόσβασης είναι απαραίτητος',
      'en': 'Old password is required',
    },
    'bhtsirxn': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'chxqijwc': {
      'el': 'Νέος κωδικός πρόσβασης',
      'en': 'New password',
    },
    'xgg640mh': {
      'el': 'Νέος κωδικός πρόσβασης',
      'en': 'New password',
    },
    'u65dj9rh': {
      'el': 'Ο νέος κωδικός πρόσβασης είναι απαραίτητος',
      'en': 'New password is required',
    },
    'nv3akm7n': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    '8faa3g1w': {
      'el': 'Νέος κωδικός πρόσβασης ξανά',
      'en': 'New password again',
    },
    '2smrpwf2': {
      'el': 'Νέος κωδικός πρόσβασης ξάνα',
      'en': 'New password again',
    },
    'vvp8qb0r': {
      'el': 'Ο νέος κωδικός πρόσβασης είναι απαραίτητος ξανά',
      'en': 'The new password is required again.',
    },
    'p4b6f34r': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'qwq4q3vf': {
      'el': 'Αλλαγή κωδικού πρόσβασης',
      'en': 'Change password',
    },
    'hrvhoin0': {
      'el': 'Αίτημα διαγραφής λογαριασμού',
      'en': 'Account deletion request',
    },
    'zqg53qg2': {
      'el':
          'Η υποβολή αιτήματος διαγραφής ενημερώνει τον διαχειριστή της πλατφόρμας. Αφού ολοκληρωθούν οι απαραίτητες ενέργειες (όπως η ενημέρωση των πελατών σας ότι αποχωρείτε από την πλατφόρμα), ο λογαριασμός σας θα διαγραφεί. Η συγκεκριμένη ενέργεια είναι οριστική και μη αναστρέψιμη.',
      'en':
          'Submitting a deletion request notifies the platform administrator. Once the necessary actions have been completed (such as informing your customers that you are leaving the platform), your account will be deleted. This action is final and irreversible.',
    },
    '9ncwht4d': {
      'el': 'Αίτημα διαγραφής',
      'en': 'Deletion request',
    },
    'et2vzdc0': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // patientsPage
  {
    '1di3wi2a': {
      'el': 'Θεραπευόμενοι',
      'en': 'Patients',
    },
    'ehtg9ceq': {
      'el': 'Αναζήτησε θεραπευόμενους με τους οποίους εχεις αντιστοιχηθεί',
      'en': 'Search for patients you have matched with',
    },
    'tha345pc': {
      'el': 'Με αδιάβαστα μυνήματα',
      'en': 'With unread messages',
    },
    'tycu6hd0': {
      'el': 'Email',
      'en': 'E-mail',
    },
    'vlqzvnvq': {
      'el': 'Τηλ',
      'en': 'Tel.',
    },
    'ldtulldx': {
      'el': 'E',
      'en': 'E',
    },
    'uwbmuj0h': {
      'el': ' ',
      'en': '',
    },
    'eqsut0v8': {
      'el': 'Ελένη Κωνσταντίνου',
      'en': 'Eleni Konstantinou',
    },
    'ek7q9k92': {
      'el': ' ',
      'en': '',
    },
    '6u3bqqhl': {
      'el': 'Ετών',
      'en': 'Years',
    },
    '8g24ecak': {
      'el': ',    ',
      'en': ',',
    },
    'p7a008f5': {
      'el': 'Φύλο',
      'en': 'Sex',
    },
    '1eew7sh1': {
      'el': ' ',
      'en': '',
    },
    'lozaw1wd': {
      'el': 'Συνομιλήστε με τον ασθενή',
      'en': 'Talk to the patient',
    },
    'qk0olj5o': {
      'el': 'Ιστορικό συνεδριών',
      'en': 'Session history',
    },
    'oxw0yedx': {
      'el': 'Οδηγίες προς το chatbot',
      'en': 'Instructions to the chatbot',
    },
    'o7msyf3f': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // editSchedule
  {
    'c36l0pzy': {
      'el': 'Διαμόρφωση διαθεσιμότητας',
      'en': 'Availability configuration',
    },
    'g7elzhjo': {
      'el':
          'Επίλεξε τις ώρες σου για κάθε ημέρα, καθώς και τυχόν αλλαγές που αφορούν συγκεκριμένες ημερομηνίες.',
      'en':
          'Choose your hours for each day, as well as any changes that apply to specific dates.',
    },
    'ds9zy6mu': {
      'el': 'Αποθήκευση αλλαγών',
      'en': 'Save changes',
    },
    'jgidj00k': {
      'el': 'Εβδομαδιαία διαθεσιμότητα',
      'en': 'Weekly availability',
    },
    'fzirbxy9': {
      'el':
          'Επίλεξε τις ώρες κατά τις οποίες μπορείς να πραγματοποιήσεις συνεδρίες κάθε ημέρα. Οι συνεδρίες διαρκούν 45 λεπτά και ξεκινούν ακριβώς στην ώρα τους, μεταξύ 12:00 και 21:00.',
      'en':
          'Choose the times you can have sessions each day. Sessions last 45 minutes and start exactly on time, between 12:00 and 21:00.',
    },
    'q706254e': {
      'el': 'Τουλάχιστον 15 ώρες την εβδομάδα',
      'en': 'At least 15 hours per week',
    },
    'sgr7d4nr': {
      'el':
          'Χρειάζεται να διαθέτεις τουλάχιστον 15 ώρες την εβδομάδα, ώστε να πληροίς τις προϋποθέσεις για να συμμετάσχεις στον αλγόριθμο αντιστοίχισης.',
      'en':
          'You need to commit at least 15 hours per week to be eligible to participate in the matching algorithm.',
    },
    '2qihrtm8': {
      'el': ' ',
      'en': '',
    },
    'dxlu4puc': {
      'el': 'από',
      'en': 'from',
    },
    '9leiexu8': {
      'el': ' ',
      'en': '',
    },
    'ubxdh786': {
      'el': '15',
      'en': '15',
    },
    '6mz563r9': {
      'el': ' ',
      'en': '',
    },
    'vw38dks2': {
      'el': 'Ώρες',
      'en': 'Hours',
    },
    'fa98w8ad': {
      'el': '',
      'en': '',
    },
    '2dwzxw1o': {
      'el': 'Δευτέρα',
      'en': 'Monday',
    },
    '28r14etd': {
      'el': 'Μη διαθέσιμος',
      'en': 'Unavailable',
    },
    'vz5vmi0u': {
      'el': '12 μ.μ. - 1 μ.μ.',
      'en': '12 pm - 1 pm',
    },
    'wefcvdlf': {
      'el': '1 μ.μ. - 2 μ.μ.',
      'en': '1 p.m. - 2 p.m.',
    },
    'o4ics9iq': {
      'el': '2 μ.μ. - 3 μ.μ.',
      'en': '2 p.m. - 3 p.m.',
    },
    'rpkr30ec': {
      'el': '3 μ.μ. - 4 μ.μ.',
      'en': '3 p.m. - 4 p.m.',
    },
    'vqlywygg': {
      'el': '4 μ.μ. - 5 μ.μ.',
      'en': '4 p.m. - 5 p.m.',
    },
    '1073erqq': {
      'el': '5 μ.μ. - 6 μ.μ.',
      'en': '5 p.m. - 6 p.m.',
    },
    'h91aswcx': {
      'el': '6 μ.μ. - 7 μ.μ.',
      'en': '6 p.m. - 7 p.m.',
    },
    '1sag3ud7': {
      'el': '7 μ.μ. - 8 μ.μ.',
      'en': '7 p.m. - 8 p.m.',
    },
    'z6xda0uj': {
      'el': '8 μ.μ. - 9 μ.μ.',
      'en': '8 p.m. - 9 p.m.',
    },
    '3d5u0c1g': {
      'el': 'Τρίτη',
      'en': 'Tuesday',
    },
    'u4l5b9li': {
      'el': 'Μη διαθέσιμος',
      'en': 'Unavailable',
    },
    '8dgiilr0': {
      'el': '12 μ.μ. - 1 μ.μ.',
      'en': '12 pm - 1 pm',
    },
    'gj5yi00l': {
      'el': '1 μ.μ. - 2 μ.μ.',
      'en': '1 p.m. - 2 p.m.',
    },
    't93ijnuj': {
      'el': '2 μ.μ. - 3 μ.μ.',
      'en': '2 p.m. - 3 p.m.',
    },
    '8xnvmnd9': {
      'el': '3 μ.μ. - 4 μ.μ.',
      'en': '3 p.m. - 4 p.m.',
    },
    'ykhxcblb': {
      'el': '4 μ.μ. - 5 μ.μ.',
      'en': '4 p.m. - 5 p.m.',
    },
    'figtw0uf': {
      'el': '5 μ.μ. - 6 μ.μ.',
      'en': '5 p.m. - 6 p.m.',
    },
    '39rsix9c': {
      'el': '6 μ.μ. - 7 μ.μ.',
      'en': '6 p.m. - 7 p.m.',
    },
    'o4gzeo3o': {
      'el': '7 μ.μ. - 8 μ.μ.',
      'en': '7 p.m. - 8 p.m.',
    },
    'o7atlyov': {
      'el': '8 μ.μ. - 9 μ.μ.',
      'en': '8 p.m. - 9 p.m.',
    },
    'd6xikm91': {
      'el': 'Τετάρτη',
      'en': 'Wednesday',
    },
    'esoj92xb': {
      'el': 'Μη διαθέσιμος',
      'en': 'Unavailable',
    },
    'rgkltyok': {
      'el': '12 μ.μ. - 1 μ.μ.',
      'en': '12 pm - 1 pm',
    },
    'khpe7ta0': {
      'el': '1 μ.μ. - 2 μ.μ.',
      'en': '1 p.m. - 2 p.m.',
    },
    'zaryj1d5': {
      'el': '2 μ.μ. - 3 μ.μ.',
      'en': '2 p.m. - 3 p.m.',
    },
    'odjw8tbt': {
      'el': '3 μ.μ. - 4 μ.μ.',
      'en': '3 p.m. - 4 p.m.',
    },
    'vmx8fjj7': {
      'el': '4 μ.μ. - 5 μ.μ.',
      'en': '4 p.m. - 5 p.m.',
    },
    'csqkkfg9': {
      'el': '5 μ.μ. - 6 μ.μ.',
      'en': '5 p.m. - 6 p.m.',
    },
    'f3w6vgv2': {
      'el': '6 μ.μ. - 7 μ.μ.',
      'en': '6 p.m. - 7 p.m.',
    },
    'z4ywedxk': {
      'el': '7 μ.μ. - 8 μ.μ.',
      'en': '7 p.m. - 8 p.m.',
    },
    'uix4p50t': {
      'el': '8 μ.μ. - 9 μ.μ.',
      'en': '8 p.m. - 9 p.m.',
    },
    '0bxatps3': {
      'el': 'Πέμπτη',
      'en': 'Thursday',
    },
    'f232knvx': {
      'el': 'Μη διαθέσιμος',
      'en': 'Unavailable',
    },
    'ayikm72j': {
      'el': '12 μ.μ. - 1 μ.μ.',
      'en': '12 pm - 1 pm',
    },
    'yjwnd2ka': {
      'el': '1 μ.μ. - 2 μ.μ.',
      'en': '1 p.m. - 2 p.m.',
    },
    'y78aqmrw': {
      'el': '2 μ.μ. - 3 μ.μ.',
      'en': '2 p.m. - 3 p.m.',
    },
    'vgdxjpwl': {
      'el': '3 μ.μ. - 4 μ.μ.',
      'en': '3 p.m. - 4 p.m.',
    },
    'f2jst7o6': {
      'el': '4 μ.μ. - 5 μ.μ.',
      'en': '4 p.m. - 5 p.m.',
    },
    'plv9f393': {
      'el': '5 μ.μ. - 6 μ.μ.',
      'en': '5 p.m. - 6 p.m.',
    },
    'twjojtc2': {
      'el': '6 μ.μ. - 7 μ.μ.',
      'en': '6 p.m. - 7 p.m.',
    },
    'tmwgpcic': {
      'el': '7 μ.μ. - 8 μ.μ.',
      'en': '7 p.m. - 8 p.m.',
    },
    'cl0z3svx': {
      'el': '8 μ.μ. - 9 μ.μ.',
      'en': '8 p.m. - 9 p.m.',
    },
    '347hknit': {
      'el': 'Παρασκευή',
      'en': 'Friday',
    },
    'ig54cuxs': {
      'el': 'Μη διαθέσιμος',
      'en': 'Unavailable',
    },
    'l091l416': {
      'el': '12 μ.μ. - 1 μ.μ.',
      'en': '12 pm - 1 pm',
    },
    'hvps101o': {
      'el': '1 μ.μ. - 2 μ.μ.',
      'en': '1 p.m. - 2 p.m.',
    },
    'w1tjn1gu': {
      'el': '2 μ.μ. - 3 μ.μ.',
      'en': '2 p.m. - 3 p.m.',
    },
    'kpc9bd00': {
      'el': '3 μ.μ. - 4 μ.μ.',
      'en': '3 p.m. - 4 p.m.',
    },
    'hpshddh4': {
      'el': '4 μ.μ. - 5 μ.μ.',
      'en': '4 p.m. - 5 p.m.',
    },
    'fjeqafpc': {
      'el': '5 μ.μ. - 6 μ.μ.',
      'en': '5 p.m. - 6 p.m.',
    },
    'kxl3fl8h': {
      'el': '6 μ.μ. - 7 μ.μ.',
      'en': '6 p.m. - 7 p.m.',
    },
    '9q4ymppd': {
      'el': '7 μ.μ. - 8 μ.μ.',
      'en': '7 p.m. - 8 p.m.',
    },
    '2u6ptq4r': {
      'el': '8 μ.μ. - 9 μ.μ.',
      'en': '8 p.m. - 9 p.m.',
    },
    '2hnsq432': {
      'el': 'Σάββατο',
      'en': 'Saturday',
    },
    '4tcrnnhg': {
      'el': 'Μη διαθέσιμος',
      'en': 'Unavailable',
    },
    'yj94yvqx': {
      'el': '12 μ.μ. - 1 μ.μ.',
      'en': '12 pm - 1 pm',
    },
    'ic11j3lm': {
      'el': '1 μ.μ. - 2 μ.μ.',
      'en': '1 p.m. - 2 p.m.',
    },
    '4tzkiith': {
      'el': '2 μ.μ. - 3 μ.μ.',
      'en': '2 p.m. - 3 p.m.',
    },
    'q437wd67': {
      'el': '3 μ.μ. - 4 μ.μ.',
      'en': '3 p.m. - 4 p.m.',
    },
    'oyj7ft7e': {
      'el': '4 μ.μ. - 5 μ.μ.',
      'en': '4 p.m. - 5 p.m.',
    },
    'vsz4oozt': {
      'el': '5 μ.μ. - 6 μ.μ.',
      'en': '5 p.m. - 6 p.m.',
    },
    '7oojj2qn': {
      'el': '6 μ.μ. - 7 μ.μ.',
      'en': '6 p.m. - 7 p.m.',
    },
    'zsuusqh9': {
      'el': '7 μ.μ. - 8 μ.μ.',
      'en': '7 p.m. - 8 p.m.',
    },
    '9ouh1muw': {
      'el': '8 μ.μ. - 9 μ.μ.',
      'en': '8 p.m. - 9 p.m.',
    },
    '8vzu1rc5': {
      'el': 'Κυριακή',
      'en': 'Sunday',
    },
    '327gz3i2': {
      'el': 'Μη διαθέσιμος',
      'en': 'Unavailable',
    },
    'ws83wqr2': {
      'el': '12 μ.μ. - 1 μ.μ.',
      'en': '12 pm - 1 pm',
    },
    'lue9jo23': {
      'el': '1 μ.μ. - 2 μ.μ.',
      'en': '1 p.m. - 2 p.m.',
    },
    '2oakoomw': {
      'el': '2 μ.μ. - 3 μ.μ.',
      'en': '2 p.m. - 3 p.m.',
    },
    '0k94obq4': {
      'el': '3 μ.μ. - 4 μ.μ.',
      'en': '3 p.m. - 4 p.m.',
    },
    '96w9cgo1': {
      'el': '4 μ.μ. - 5 μ.μ.',
      'en': '4 p.m. - 5 p.m.',
    },
    '1kgrbm7b': {
      'el': '5 μ.μ. - 6 μ.μ.',
      'en': '5 p.m. - 6 p.m.',
    },
    '4ns10ijf': {
      'el': '6 μ.μ. - 7 μ.μ.',
      'en': '6 p.m. - 7 p.m.',
    },
    '564qcnrn': {
      'el': '7 μ.μ. - 8 μ.μ.',
      'en': '7 p.m. - 8 p.m.',
    },
    '1g28dy7s': {
      'el': '8 μ.μ. - 9 μ.μ.',
      'en': '8 p.m. - 9 p.m.',
    },
    '4qtya3de': {
      'el': 'Διαχείριση έκτακτων εξαιρέσεων',
      'en': 'Emergency exception management',
    },
    '4h0u72qp': {
      'el':
          'Αλλάξτε το ωράριό σας για μια συγκεκριμένη ημερομηνία — επιλέξτε μια μικρότερη διάρκεια ή αποκλείστε την ημέρα εντελώς.',
      'en':
          'Change your schedule for a specific date — choose a shorter duration or block the day altogether.',
    },
    'bphbh5jk': {
      'el': 'Δημιουργία εξαίρεσης',
      'en': 'Create an exception',
    },
    'hj69ccib': {
      'el': 'Επιλογή ημερομηνίας',
      'en': 'Select date',
    },
    'nzjplz3u': {
      'el': 'Μη διαθέσιμος \n    όλη μέρα',
      'en': 'Unavailable \nall day',
    },
    'mxamn4vz': {
      'el': 'Θα αποκλειστούν όλες οι ώρες της επιλεγμένης ημέρας.',
      'en': 'All hours of the selected day will be blocked.',
    },
    '50e9390g': {
      'el': 'Συγκεκριμένες\n          ώρες',
      'en': 'Specific\nhours',
    },
    'dbl1ldkn': {
      'el': 'Επιλογή μη διαθέσιμων ημερών',
      'en': 'Select unavailable days',
    },
    'sc8n9ldk': {
      'el': '12 μ.μ. - 1 μ.μ.',
      'en': '12 pm - 1 pm',
    },
    '0ibalyeu': {
      'el': '1 μ.μ. - 2 μ.μ.',
      'en': '1 p.m. - 2 p.m.',
    },
    'plu9cl9l': {
      'el': '2 μ.μ. - 3 μ.μ.',
      'en': '2 p.m. - 3 p.m.',
    },
    'ke3kj5dm': {
      'el': '3 μ.μ. - 4 μ.μ.',
      'en': '3 p.m. - 4 p.m.',
    },
    'lhtw105g': {
      'el': '4 μ.μ. - 5 μ.μ.',
      'en': '4 p.m. - 5 p.m.',
    },
    'i86663wh': {
      'el': '5 μ.μ. - 6 μ.μ.',
      'en': '5 p.m. - 6 p.m.',
    },
    'zqztc14x': {
      'el': '6 μ.μ. - 7 μ.μ.',
      'en': '6 p.m. - 7 p.m.',
    },
    'nl7wwysx': {
      'el': '7 μ.μ. - 8 μ.μ.',
      'en': '7 p.m. - 8 p.m.',
    },
    '5xbsyv3q': {
      'el': '8 μ.μ. - 9 μ.μ.',
      'en': '8 p.m. - 9 p.m.',
    },
    '7ug2av0n': {
      'el': 'Αποθήκευση',
      'en': 'Storage',
    },
    'b87g8fj4': {
      'el': 'Ακύρωση',
      'en': 'Annulment',
    },
    'yrz7xho9': {
      'el': 'Αποθηκευμένες εξαιρέσεις',
      'en': 'Saved exceptions',
    },
    'f4g4isw5': {
      'el': 'Ημερομηνία:',
      'en': 'Date:',
    },
    'z88wh8r6': {
      'el': 'Ώρα:',
      'en': 'Time:',
    },
    '32qn5tf2': {
      'el': 'Αιτιολόγηση:',
      'en': 'Justification:',
    },
    'qcc0c42m': {
      'el': 'Μη διαθεσιμότητα μακράς διάρκειας',
      'en': 'Long-term unavailability',
    },
    '2x6k7gqr': {
      'el': 'Επιλέξτε έτος',
      'en': 'Select year',
    },
    'b8k3f2tf': {
      'el': 'Επιλογή',
      'en': 'Selection',
    },
    '0uwlqysi': {
      'el': 'Search...',
      'en': 'Search...',
    },
    'uq4x7cgh': {
      'el': 'Επιλέξτε μήνας',
      'en': 'Select month',
    },
    'sw8j5h3r': {
      'el': 'Επιλογή',
      'en': 'Selection',
    },
    '0o48jnxa': {
      'el': 'Search...',
      'en': 'Search...',
    },
    'hoiyxkoo': {
      'el': 'Ιανουάριος',
      'en': 'January',
    },
    'p9mt4mhg': {
      'el': 'Φεβρουάριος',
      'en': 'February',
    },
    'impeuue7': {
      'el': 'Μάρτιος',
      'en': 'March',
    },
    'lebrctwh': {
      'el': 'Απρίλιος',
      'en': 'April',
    },
    '238ok7vk': {
      'el': 'Μάιος',
      'en': 'May',
    },
    'c66rlh0x': {
      'el': 'Ιούνιος',
      'en': 'June',
    },
    'z4cad8c6': {
      'el': 'Ιούλιος',
      'en': 'July',
    },
    'cu82mcsv': {
      'el': 'Αύγουστος',
      'en': 'August',
    },
    'a4rbcpvl': {
      'el': 'Σεπτέμβριος',
      'en': 'September',
    },
    'ciwoucqv': {
      'el': 'Οκτώβριος',
      'en': 'October',
    },
    '8bcant7q': {
      'el': 'Νοέμβριος',
      'en': 'November',
    },
    'b0nu6msh': {
      'el': 'Δεκέμβριος',
      'en': 'December',
    },
    '7rngx5xs': {
      'el': 'Προσθήκη',
      'en': 'Add',
    },
    'mmpnjbsm': {
      'el': 'Αποθηκευμένοι μήνες μη διαθεσιμότητας',
      'en': 'Stored months of unavailability',
    },
    'u4pafp2t': {
      'el': 'Μήνας: ',
      'en': 'Month:',
    },
    'aifum51u': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // historyPage
  {
    'yo97qilp': {
      'el': 'Ιστορικό',
      'en': 'History',
    },
    'ofs9qcfa': {
      'el': 'Οι συνεδρίες και οι αντιστοιχίσεις σου, ομαδοποιημένες ανά μήνα.',
      'en': 'Your sessions and matches, grouped by month.',
    },
    'tdujde17': {
      'el': 'Συνεδρία',
      'en': 'Session',
    },
    'mbtm6c7u': {
      'el': '  ',
      'en': '',
    },
    'a0hhnmwg': {
      'el': 'Πληροφορίες ασθενούς',
      'en': 'Patient information',
    },
    'q6dyy0p0': {
      'el': 'Ο Ασθενής σταμάτησε την συνεργασία ',
      'en': 'The patient stopped cooperating.',
    },
    's8c7dz7u': {
      'el': ' ',
      'en': '',
    },
    'ly6apbe9': {
      'el': 'Μαρία Παπαδοπούλου',
      'en': 'Maria Papadopoulou',
    },
    't8vesfx2': {
      'el': 'Νέα αντιστοίχιση με ασθενή',
      'en': 'New patient match',
    },
    'jp59zj8s': {
      'el': ' ',
      'en': '',
    },
    '134ecvrq': {
      'el': 'Μαρία Παπαδοπούλου',
      'en': 'Maria Papadopoulou',
    },
    't63smbah': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // statisticsPage
  {
    'njyksvyl': {
      'el': 'Στατιστικά',
      'en': 'Statistics',
    },
    'ndieod1e': {
      'el': 'Επισκόπηση της δραστηριότητάς σας.',
      'en': 'Overview of your activity.',
    },
    'zh8yax4w': {
      'el': 'Αντιστοιχισμένοι ασθενείς',
      'en': 'Matched patients',
    },
    '7thdck24': {
      'el': 'Ολοκληρωμένες συνεδρίες',
      'en': 'Completed sessions',
    },
    'g7w0hx4p': {
      'el': 'Ποσοστό αλλαγών',
      'en': 'Change rate',
    },
    'f5dr4234': {
      'el': 'Ανενεργοί ασθενείς',
      'en': 'Inactive patients',
    },
    'ahkwpgy2': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // supportPage
  {
    'j0fgz5yu': {
      'el': 'Υποστήριξη',
      'en': 'Support',
    },
    'xdvyxmp1': {
      'el': 'Είμαστε εδώ για να σας βοηθήσουμε.',
      'en': 'We are here to help you.',
    },
    'fzip5mpp': {
      'el':
          'Χρειάζεστε βοήθεια ή αντιμετωπίζετε κάποιο τεχνικό πρόβλημα; Στείλτε μας ένα μήνυμα και η ομάδα μας θα επικοινωνήσει μαζί σας το συντομότερο δυνατό.',
      'en':
          'Need help or are you experiencing a technical issue? Send us a message and our team will contact you as soon as possible.',
    },
    '5iergz3x': {
      'el': 'Θέμα',
      'en': 'Theme',
    },
    'bxuzjxui': {
      'el': 'Το θέμα είναι απαραίτητο',
      'en': 'The topic is necessary.',
    },
    'kfnge6in': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'm8w8v59o': {
      'el': 'Μήνυμα',
      'en': 'Message',
    },
    '6fg3gkyg': {
      'el': 'Το μύνημα είναι απαραίτητο',
      'en': 'The message is required.',
    },
    'hw8k25l6': {
      'el': 'Please choose an option from the dropdown',
      'en': '',
    },
    'ed8boi0q': {
      'el': 'Αποστολή',
      'en': 'Send',
    },
    'vniiwfj0': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // PersonalDataUpdate
  {
    '8ultuxia': {
      'el': 'Επεξεργασία προφίλ',
      'en': 'Edit profile',
    },
    '4us09gcz': {
      'el': 'Βήμα 1 από 10',
      'en': 'Step 1 of 10',
    },
    'hnp38gef': {
      'el': 'Προσωπικά στοιχεία',
      'en': 'Personal information',
    },
    'czzzj05d': {
      'el': 'Όνομα',
      'en': 'Name',
    },
    'orqos4fu': {
      'el': 'π.χ. το όνομα σας',
      'en': 'e.g. your name',
    },
    'yt7naplm': {
      'el': 'Το όνομα είναι απαραίτητο',
      'en': 'Name is required',
    },
    'xexf0lxh': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'z0quza66': {
      'el': 'Επίθετο',
      'en': 'Adjective',
    },
    'gy7opiwc': {
      'el': 'π.χ. το επίθετο σας',
      'en': 'e.g. your last name',
    },
    'jf2izxnf': {
      'el': 'Το επίθετο είναι απαραίτητο',
      'en': 'The adjective is required.',
    },
    'xgcqdk2y': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'rc6nctl2': {
      'el': 'Ηλικία',
      'en': 'Age',
    },
    'g4zuxhwd': {
      'el': '30',
      'en': '30',
    },
    '41oaaplq': {
      'el': 'Η ηλικία είναι απαραίτητη',
      'en': 'Age is required',
    },
    'x2ri9aqg': {
      'el': 'Η ηλικία πρέπει να είναι από 18 έως 65',
      'en': 'Age must be between 18 and 65',
    },
    'gx2fj4p6': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'pgkfz532': {
      'el': '18-65',
      'en': '18-65',
    },
    '4nv1op7a': {
      'el': 'Φύλο',
      'en': 'Sex',
    },
    '9r7wsosa': {
      'el': 'Άντρας',
      'en': 'Man',
    },
    '6e813pp9': {
      'el': 'Γυναίκα',
      'en': 'Woman',
    },
    'ckjyjst4': {
      'el': 'Μη δυαδικό',
      'en': 'Non-binary',
    },
    'o6ucx0pl': {
      'el': 'Χώρα',
      'en': 'Country',
    },
    'qdmkkice': {
      'el': 'Ελλάδα',
      'en': 'Greece',
    },
    'pfy536gb': {
      'el': 'Αγγλία',
      'en': 'England',
    },
    '7b0n7h59': {
      'el': 'Άλλη χώρα',
      'en': 'Another country',
    },
    'g6anmk61': {
      'el': 'Γλώσσες στις οποίες παρέχει θεραπεία',
      'en': 'Languages in which it provides treatment',
    },
    '2k3umhmy': {
      'el': 'Ελληνικά',
      'en': 'Greek',
    },
    'xhmw83jy': {
      'el': 'Αγγλικά',
      'en': 'English',
    },
    '7g8vepsq': {
      'el': 'Γερμανικά',
      'en': 'German',
    },
    'pdq98syu': {
      'el': 'Γαλλικά',
      'en': 'French',
    },
    'rjb5xprr': {
      'el': 'Ισπανικά',
      'en': 'Spanish',
    },
    '0gi8plvh': {
      'el': 'Άλλη γλωσσα',
      'en': 'Another language',
    },
    '6phagozu': {
      'el': 'Τηλέφωνο επικοινωνίας',
      'en': 'Contact telephone number',
    },
    'smwoixat': {
      'el': 'GR',
      'en': 'GR',
    },
    's2isq2zu': {
      'el': 'Search...',
      'en': 'Search...',
    },
    '0rx9mlrt': {
      'el': 'GR',
      'en': 'GR',
    },
    'g2u6ycb2': {
      'el': 'EN',
      'en': 'EN',
    },
    '26kub646': {
      'el': 'Η ηλικια ειναι απαραιτητή',
      'en': 'Age is required.',
    },
    'xtgj7fwp': {
      'el': 'Μη έγγυρη τιμή ηλικίας',
      'en': 'Invalid age value',
    },
    'ya1vyek4': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'u25n5kqu': {
      'el': 'Αποθήκευση αλλαγών',
      'en': 'Save changes',
    },
    't3827d9h': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'mzzw8ztm': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'w1cwq7zl': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // licenceNumberUpdate
  {
    'gzeqqyfq': {
      'el': 'Επεξεργασία προφίλ',
      'en': 'Edit profile',
    },
    'j8oqaiv4': {
      'el': 'Βήμα 4 από 10',
      'en': 'Step 4 of 10',
    },
    'yjfjy9gy': {
      'el': 'Άδεια άσκησης επαγγέλματος',
      'en': 'License to practice a profession',
    },
    '9lr2wlvg': {
      'el': 'Αριθμός άδειας ασκήσεως επαγγέλματος',
      'en': 'Professional license number',
    },
    'pwt2ab3f': {
      'el': 'π.χ. 12345',
      'en': 'e.g. 12345',
    },
    'qh1scqjz': {
      'el': 'Ο αιθμος αδειας είναι απαραίτητος',
      'en': 'The word \"adie\" is necessary.',
    },
    'quf6xgn5': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'so1ed1yw': {
      'el': 'Χώρα έκδοσης',
      'en': 'Country of issue',
    },
    '2ucum7lm': {
      'el': 'Ελλάδα',
      'en': 'Greece',
    },
    'd6joiqkr': {
      'el': 'Έτος έκδοσης',
      'en': 'Year of publication',
    },
    'ix6n7uw5': {
      'el': '2026',
      'en': '2026',
    },
    'hqxkvklw': {
      'el': 'Search...',
      'en': 'Search...',
    },
    'ecayfyta': {
      'el': 'Αποθήκευση αλλαγών',
      'en': 'Save changes',
    },
    'uakebtrs': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'tjtcqkg8': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    '4s3knsmi': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // bioNoteUpdate
  {
    '1nov3vjg': {
      'el': 'Επεξεργασία προφίλ',
      'en': 'Edit profile',
    },
    'bsa3m3qi': {
      'el': 'Βήμα 8 από 10',
      'en': 'Step 8 of 10',
    },
    'w6ow45zh': {
      'el': 'Γράψτε μια σύντομη παρουσίαση',
      'en': 'Write a short presentation',
    },
    'tfoqxvmx': {
      'el': 'Γράψτε μια σύντομη παρουσίαση για εσάς...',
      'en': 'Write a short introduction about yourself...',
    },
    '9yhohtev': {
      'el': '\"Παρακαλούμε γράψτε μια σύντομη παρουσίαση για να συνεχίσετε.',
      'en': '\"Please write a short introduction to continue.\"',
    },
    '874ukoxm': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'htrizq4l': {
      'el': 'Αποθήκευση αλλαγών',
      'en': 'Save changes',
    },
    'lqy9hvgs': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'vapxs6sg': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'cyh5wqbf': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // educationUpdate
  {
    'fs3wjo6y': {
      'el': 'Επεξεργασία προφίλ',
      'en': 'Edit profile',
    },
    'kz4zajm9': {
      'el': 'Βήμα 3 από 10',
      'en': 'Step 3 of 10',
    },
    'p5cep2uo': {
      'el': 'Εκπαίδευση',
      'en': 'Education',
    },
    'fmdoxtsi': {
      'el': 'Τίτλος πτυχίου',
      'en': 'Degree title',
    },
    'fy2xdshg': {
      'el': 'Όνομα πανεπιστημίου',
      'en': 'University name',
    },
    'yzp0y2n3': {
      'el': 'Το όνομα πανεπιστημίου είναι απαραίτητο',
      'en': 'University name is required',
    },
    'sut7380y': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'jwv11dcq': {
      'el': 'Μεταπτυχιακά / Ειδίκευση',
      'en': 'Postgraduate / Specialization',
    },
    '7qloat7i': {
      'el': 'Όνομα μεταπτυχιακού / ειδίκευσης',
      'en': 'Name of postgraduate/specialization',
    },
    'dswbq2yl': {
      'el': 'Διδακτορικο (Προαιρετικά)',
      'en': 'Doctorate (Optional)',
    },
    '3twr3wan': {
      'el': 'Τίτλος διδακτορικού',
      'en': 'Doctoral title',
    },
    'gs8rig6m': {
      'el': 'Πιστοποιήσεις (Προαιρετικά  έως 5)',
      'en': 'Certifications (Optional up to 5)',
    },
    'pfzts9c5': {
      'el': 'Τιτλος πιστοποίησης',
      'en': 'Certification title',
    },
    'vtbcyfwp': {
      'el': 'Τιτλος πιστοποίησης',
      'en': 'Certification title',
    },
    'nehbvt7m': {
      'el': 'Τιτλος πιστοποίησης',
      'en': 'Certification title',
    },
    'inm8cf2l': {
      'el': 'Τιτλος πιστοποίησης',
      'en': 'Certification title',
    },
    '4akqakok': {
      'el': 'Τιτλος πιστοποίησης',
      'en': 'Certification title',
    },
    't4pp2apk': {
      'el': 'Αποθήκευση αλλαγών',
      'en': 'Save changes',
    },
    '404rfap4': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'cemfplsh': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    '9zzbb3e4': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // therapyFieldsUpdate
  {
    'o5yrx5lj': {
      'el': 'Επεξεργασία προφίλ',
      'en': 'Edit profile',
    },
    'otosa1e7': {
      'el': 'Βήμα 6 από 10',
      'en': 'Step 6 of 10',
    },
    'qcqjroej': {
      'el': 'Ποιές θεραπευτικές προσεγγίσεις εφαρμόζετε;',
      'en': 'What therapeutic approaches do you apply?',
    },
    '4jrea4z0': {
      'el': 'Άγχος',
      'en': 'Stress',
    },
    '0achcn3q': {
      'el': 'Κατάθλιψη',
      'en': 'Depression',
    },
    'u7n541j8': {
      'el': 'PTSD',
      'en': 'PTSD',
    },
    'uers6v7m': {
      'el': 'OCD',
      'en': 'OCD',
    },
    'iz4l6nx9': {
      'el': 'Διπολική διαταραχή',
      'en': 'Bipolar disorder',
    },
    'uqt6ku9r': {
      'el': 'Διαταραχές προσωπικότητας',
      'en': 'Personality disorders',
    },
    'oqq65l58': {
      'el': 'ADHD',
      'en': 'ADHD',
    },
    'fz8a9lzs': {
      'el': 'Πένθος',
      'en': 'Mourning',
    },
    'ah52wym8': {
      'el': 'Burnout',
      'en': 'Burnout',
    },
    'v2lxm21i': {
      'el': 'Αυτοεκτίμηση',
      'en': 'Self-esteem',
    },
    'v0a70ifg': {
      'el': 'Διαχείριση θυμού',
      'en': 'Anger management',
    },
    'i4vrw0ze': {
      'el': 'Σχέσεις',
      'en': 'Relationships',
    },
    'tziecn9d': {
      'el': 'Ζευγάρια',
      'en': 'Couples',
    },
    'hqovuizc': {
      'el': 'Οικογένεια',
      'en': 'Family',
    },
    'iqc22nt1': {
      'el': 'Σεξουαλική υγεία',
      'en': 'Sexual health',
    },
    'b0itld4r': {
      'el': 'LGBTQ+',
      'en': 'LGBTQ+',
    },
    '4pqwjw6u': {
      'el': 'Χρήση ουσιών',
      'en': 'Substance use',
    },
    'smrr1xsi': {
      'el': 'Διατροφικές διαταραχές',
      'en': 'Eating disorders',
    },
    'b0v39qkd': {
      'el': 'Ψυχοογκολογία',
      'en': 'Psycho-oncology',
    },
    '9smknhxv': {
      'el': 'Χρόνιος πόνος',
      'en': 'Chronic pain',
    },
    'dhbffzc0': {
      'el': 'Αποθήκευση αλλαγών',
      'en': 'Save changes',
    },
    'kh6b93ez': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    '9t7svob7': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'y3k2lw6m': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // therapeuticApproachUpdate
  {
    'mdhnzx37': {
      'el': 'Επεξεργασία προφίλ',
      'en': 'Edit profile',
    },
    'd3n77iq9': {
      'el': 'Βήμα 5 από 10',
      'en': 'Step 5 of 10',
    },
    'kgl7hkel': {
      'el': 'Ποιές θεραπευτικές προσεγγίσεις εφαρμόζετε;',
      'en': 'What therapeutic approaches do you apply?',
    },
    'xqzl7k1c': {
      'el': 'CBT',
      'en': 'CBT',
    },
    '22zpqte8': {
      'el': 'REBT',
      'en': 'REBT',
    },
    'e7b9c2ab': {
      'el': 'ACT',
      'en': 'ACT',
    },
    '0wm7umv5': {
      'el': 'DBT',
      'en': 'DBT',
    },
    'jhnln6r0': {
      'el': 'EMDR',
      'en': 'EMDR',
    },
    'xd0j5fat': {
      'el': 'Ψυχοδυναμική',
      'en': 'Psychodynamics',
    },
    'z4u3bn6x': {
      'el': 'Συστημική',
      'en': 'Systemic',
    },
    '9g2mrm2j': {
      'el': 'Gestalt',
      'en': 'Gestalt',
    },
    '460zposg': {
      'el': 'Person-Centered',
      'en': 'Person-Centered',
    },
    'o7sgxg08': {
      'el': 'Integrative',
      'en': 'Integrative',
    },
    'iug0wdo4': {
      'el': 'Mindfulness-Based',
      'en': 'Mindfulness-Based',
    },
    'co5fzhaa': {
      'el': 'Ψυχανάλυση',
      'en': 'Psychoanalysis',
    },
    '9s2bpom0': {
      'el': 'Αποθήκευση αλλαγών',
      'en': 'Save changes',
    },
    'jja5fc67': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    '5caxnmxa': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'ozeshmwj': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // teamsUpdate
  {
    'lk84b45w': {
      'el': 'Επεξεργασία προφίλ',
      'en': 'Edit profile',
    },
    'fezpuqcs': {
      'el': 'Βήμα 7 από 10',
      'en': 'Step 7 of 10',
    },
    'gcojgbi4': {
      'el': 'Με ποιες ηλικίες εργάζεστε;',
      'en': 'What ages do you work with?',
    },
    '9lt2ghvt': {
      'el': 'Παιδιά',
      'en': 'Children',
    },
    'puibc5q4': {
      'el': 'Έφηβοι',
      'en': 'Teenagers',
    },
    'q4gwpctk': {
      'el': 'Ενήλικες',
      'en': 'Adults',
    },
    '8k5wnlra': {
      'el': 'DBT',
      'en': 'DBT',
    },
    'pisz81df': {
      'el': 'EMDR',
      'en': 'EMDR',
    },
    '9wexi2g4': {
      'el': 'Ηλικιωμένοι',
      'en': 'Elderly',
    },
    'rnfe0nuc': {
      'el': 'Παρέχετε θεραπεία σε:',
      'en': 'Provide treatment to:',
    },
    'x4exh4qk': {
      'el': 'Άτομα ',
      'en': 'People',
    },
    'e10o15i4': {
      'el': 'Ζευγάρια  ',
      'en': 'Couples',
    },
    '79o5l07v': {
      'el': 'Οικογένειες ',
      'en': 'Families',
    },
    '77exwyx3': {
      'el': 'Ομάδες',
      'en': 'Groups',
    },
    'ye75hyxz': {
      'el': 'Αποθήκευση αλλαγών',
      'en': 'Save changes',
    },
    '0pbzx1h2': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    '64t74uhq': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'tzd4hqzv': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // ProfessionUpdate
  {
    'gvmeth9p': {
      'el': 'Επεξεργασία προφίλ',
      'en': 'Edit profile',
    },
    'j4tb353m': {
      'el': 'Βήμα 2 από 10',
      'en': 'Step 2 of 10',
    },
    's87i38qf': {
      'el': 'Επάγγελμα',
      'en': 'Profession',
    },
    'jqovrrla': {
      'el': 'Ψυχολόγος',
      'en': 'Psychologist',
    },
    'roueuyuf': {
      'el': 'Ψυχίατρος',
      'en': 'Psychiatrist',
    },
    '55zxgsn0': {
      'el': 'Ψυχοθεραπευτής',
      'en': 'Psychotherapist',
    },
    'ht2h51vk': {
      'el': 'Σύμβουλος Ψυχικής Υγείας',
      'en': 'Mental Health Counselor',
    },
    'u4ft014s': {
      'el': 'Αποθήκευση αλλαγών',
      'en': 'Save changes',
    },
    'at9fdagc': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'j6seraz8': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'zp0h1ggi': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // expectationUpdate
  {
    'e76z7y99': {
      'el': 'Επεξεργασία προφίλ',
      'en': 'Edit profile',
    },
    '2k2wsp95': {
      'el': 'Βήμα 9 από 10',
      'en': 'Step 9 of 10',
    },
    'w3r1a9ln': {
      'el': 'Τι μπορούν να περιμένουν οι θεραπευόμενοι από εσάς;',
      'en': 'What can patients expect from you?',
    },
    'czeda7aw': {
      'el': 'Γράψτε τι μπορούν να περιμένουν οι θεραπευόμενοι από εσάς;',
      'en': 'Write what can patients expect from you?',
    },
    'thoz539w': {
      'el': 'Αποθήκευση αλλαγών',
      'en': 'Save changes',
    },
    'flaj9pmp': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'acrvx2vj': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'hc0cmltl': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // uploadImage
  {
    'xxqm431q': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    'v0p15sug': {
      'el': 'Βήμα 10 από 11',
      'en': 'Step 10 of 11',
    },
    '2i9w5kf1': {
      'el': 'Ανέβασε την φωτογραφία σου',
      'en': 'Upload your photo',
    },
    '6jxt2wcr': {
      'el': 'Πατήστε για αλλαγή',
      'en': 'Click to change',
    },
    '9ldikrmr': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'ybchtugv': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'e26e6ywg': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // uploadImageUpdate
  {
    'rb72ugq6': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    'm6uqamlh': {
      'el': 'Βήμα 10 από 10',
      'en': 'Step 10 of 10',
    },
    's8w7q7g9': {
      'el': 'Ανέβασε την φωτογραφία σου',
      'en': 'Upload your photo',
    },
    'bedzj3fp': {
      'el': 'Πατήστε για αλλαγή',
      'en': 'Click to change',
    },
    'x6nnqmx5': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'zfuujk7t': {
      'el': 'Μεταβαση στο Προφίλ',
      'en': 'Go to Profile',
    },
    '5xaausdy': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // therapyStyle
  {
    'ozvd0cuh': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    'gyyc1r9u': {
      'el': 'Βήμα 6 από 11',
      'en': 'Step 6 of 11',
    },
    'hk9zbnph': {
      'el': 'Ποιό είναι το θεραπευτικό σου στυλ',
      'en': 'What is your healing style?',
    },
    '3sv7yqhu': {
      'el': 'Πολύ ήπια προσέγγιση',
      'en': 'Very gentle approach',
    },
    'fnwh2ncw': {
      'el': 'Μάλλον ήπια προσέγγιση',
      'en': 'Rather mild approach',
    },
    'mz1c09rk': {
      'el': 'Δεν έχω συγκεκριμένο στυλ',
      'en': 'I don\'t have a specific style.',
    },
    'l5e9oubr': {
      'el': 'Μάλλον άμεση προσέγγιση',
      'en': 'Rather direct approach',
    },
    '90148haa': {
      'el': 'Πολύ άμεση προσέγγιση',
      'en': 'Very direct approach',
    },
    'h7897mo5': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'h7hgcbni': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'ax9gdugo': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // therapyStyleUpdate
  {
    'qv3ozxt0': {
      'el': 'Δημιουργία προφίλ',
      'en': 'Create a profile',
    },
    '76ebdea1': {
      'el': 'Βήμα 6 από 11',
      'en': 'Step 6 of 11',
    },
    'n75dezqn': {
      'el': 'Ποιό είναι το θεραπευτικό σου στυλ',
      'en': 'What is your healing style?',
    },
    '6kfoqyd9': {
      'el': 'Πολύ ήπια προσέγγιση',
      'en': 'Very gentle approach',
    },
    'rusdiur2': {
      'el': 'Μάλλον ήπια προσέγγιση',
      'en': 'Rather mild approach',
    },
    'w0yj2pq9': {
      'el': 'Δεν έχω συγκεκριμένο στυλ',
      'en': 'I don\'t have a specific style.',
    },
    'uz54jvba': {
      'el': 'Μάλλον άμεση προσέγγιση',
      'en': 'Rather direct approach',
    },
    'q6lg4pqd': {
      'el': 'Πολύ άμεση προσέγγιση',
      'en': 'Very direct approach',
    },
    'z4lfiddo': {
      'el': 'Αποθήκευση αλλαγών',
      'en': 'Save changes',
    },
    'seulao8c': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    '6waxrf70': {
      'el': 'Επόμενο',
      'en': 'Next',
    },
    'qo3tdq7s': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // uniquePatientData
  {
    'dqinqw3l': {
      'el': 'Ε',
      'en': 'E',
    },
    'm97qwk5y': {
      'el': ' ',
      'en': '',
    },
    'ck3pupaf': {
      'el': 'Σημειώσεις',
      'en': 'Notes',
    },
    'npn3p2j6': {
      'el': 'Επιλέξτε',
      'en': 'Select',
    },
    '4mqexuz7': {
      'el': 'Search...',
      'en': 'Search...',
    },
    'zfkhnix0': {
      'el': 'Προφίλ',
      'en': 'Profile',
    },
    'j2iftgah': {
      'el': 'Ερωτηματολόγιο',
      'en': 'Questionnaire',
    },
    '74sl0atf': {
      'el': 'Τεστ ψυχολογίας',
      'en': 'Psychology test',
    },
    'mxb2xqi9': {
      'el': 'Συνομιλίες με chatbot',
      'en': 'Chatbot conversations',
    },
    'h3tfbrf8': {
      'el': 'Σημειώσεις θεραπευόμενου',
      'en': 'Patient notes',
    },
    'v6kr4bn2': {
      'el': 'Όνομα',
      'en': 'Name',
    },
    'asyqfq1r': {
      'el': ' ',
      'en': '',
    },
    '5logcr88': {
      'el': 'Ελένη Κωνσταντίνου',
      'en': 'Eleni Konstantinou',
    },
    '7odsewo9': {
      'el': 'Ηλικία',
      'en': 'Age',
    },
    'e5v4b094': {
      'el': 'Χώρα',
      'en': 'Country',
    },
    'kzr6ir9x': {
      'el': 'Γλώσσες',
      'en': 'Languages',
    },
    'deqlar3y': {
      'el': ',',
      'en': ',',
    },
    'knj5z2m6': {
      'el': 'Τηλέφωνο',
      'en': 'Phone',
    },
    '2zkvksdg': {
      'el': 'Email',
      'en': 'E-mail',
    },
    'b3chjgo3': {
      'el': 'Πως ορίζεις τον σεξουαλικό σου προσανατολισμό?',
      'en': 'How do you define your sexual orientation?',
    },
    '9yik6d8c': {
      'el': 'Ποιά είναι η οικογενειακή η συντροφική σου κατάσταση?',
      'en': 'What is your family or relationship status?',
    },
    'b82qaxel': {
      'el': 'Έχεις παιδιά?',
      'en': 'Do you have children?',
    },
    'tu0oc1pq': {
      'el': 'Ποιά είναι η επαγγελματική σου κατάσταση',
      'en': 'What is your professional status?',
    },
    'symfyv9i': {
      'el': 'Πόσο σημαντική είναι η θρησκεία στη ζωή σου?',
      'en': 'How important is religion in your life?',
    },
    '6smessd5': {
      'el': 'Πως είναι η σωματική σας υγεία',
      'en': 'How is your physical health?',
    },
    '9ryingmx': {
      'el': 'Υπάρχει κάποια απο τις παρακάτω συνήθειες που σας αφορά?',
      'en': 'Are any of the following habits relevant to you?',
    },
    '88vlqr1e': {
      'el': ',',
      'en': ',',
    },
    'ehv8kssh': {
      'el': 'Τι σε έφερε εδώ σήμερα?',
      'en': 'What brought you here today?',
    },
    '25uflntm': {
      'el': 'Ποσο καίρο αντιμετωπίζεις αυτό το πρόβλημα?',
      'en': 'How long have you been facing this problem?',
    },
    '6ym13ir9': {
      'el': 'Πόσο πολύ σε επηρεάζει αυτό το πρόβλημα στην καθημερινότητα σου?',
      'en': 'How much does this problem affect you in your daily life?',
    },
    'fmj8zwln': {
      'el': 'Ποιός είναι ο βασικός στόχος σου από τη θεραπεία?',
      'en': 'What is your main goal from treatment?',
    },
    'tqupeee9': {
      'el': ',',
      'en': ',',
    },
    'pwdgpz5i': {
      'el': 'Έχεις κάνει ξανά ψυχοθεραπεία',
      'en': 'Have you had psychotherapy again?',
    },
    'ofpl4hgz': {
      'el': 'Αν ναι, πόσο σε βοήθησε?',
      'en': 'If so, how much did it help you?',
    },
    'nemlcolz': {
      'el':
          'Λαμβάνεις αυτή τη στιγμή φαρμακευτική αγωγή για την ψυχική σου υγεία?',
      'en': 'Are you currently taking medication for your mental health?',
    },
    '28dbgozc': {
      'el': 'Έχεις κάποια επίσημη διάγνωση?',
      'en': 'Do you have an official diagnosis?',
    },
    'ayystsgk': {
      'el': ',',
      'en': ',',
    },
    'j81s3fao': {
      'el':
          'Έχεις κάνει ποτέ σκέψεις να βλάψεις τον εαυτό σου η να βάλεις τέλος στη ζωή σου?',
      'en':
          'Have you ever had thoughts of harming yourself or ending your life?',
    },
    'osbz64gj': {
      'el': 'Προτιμάς θεραπευτή?',
      'en': 'Do you prefer a therapist?',
    },
    'u3bgduj3': {
      'el': 'Ποιά θεραπευτική προσέγγιση θα προτιμούσες?',
      'en': 'Which therapeutic approach would you prefer?',
    },
    'j7dbze2k': {
      'el': 'Τι θεραπευτικό στυλ προτιμάς?',
      'en': 'What therapeutic style do you prefer?',
    },
    'ev4pufbk': {
      'el': 'Τι θα ήθελες περισσότερο απο τον θεραπευτή σου?',
      'en': 'What would you like more from your therapist?',
    },
    '0edopvzf': {
      'el': ', ',
      'en': ',',
    },
    '50wbds80': {
      'el': 'θεραπευόμενος δεν έχει ολοκληρώσει κάποιο ερωτηματολόγιο',
      'en': 'patient has not completed any questionnaire',
    },
    'kd0ihejf': {
      'el': 'PHQ-9',
      'en': 'PHQ-9',
    },
    'l5byzypd': {
      'el': 'Κατάθλιψη',
      'en': 'Depression',
    },
    'nxr3k0bg': {
      'el': 'Σκορ',
      'en': 'Score',
    },
    'v5t1gofl': {
      'el': 'Προβολή απαντήσεων?',
      'en': 'View answers?',
    },
    'meg5sefo': {
      'el': 'GAD-7',
      'en': 'GAD-7',
    },
    'gtza1jqg': {
      'el': 'Άγχος',
      'en': 'Stress',
    },
    '03kzx1ja': {
      'el': 'Σκορ',
      'en': 'Score',
    },
    'zavl8qob': {
      'el': 'Προβολή απαντήσεων?',
      'en': 'View answers?',
    },
    'ssou839f': {
      'el': 'PCL-7',
      'en': 'PCL-7',
    },
    'q7exwf6m': {
      'el': 'Ιδεοψυχαναγκασμός',
      'en': 'Obsession',
    },
    'i6fvdx8k': {
      'el': 'Σκορ',
      'en': 'Score',
    },
    'tyxqi92v': {
      'el': 'Προβολή απαντήσεων?',
      'en': 'View answers?',
    },
    '2zujtslw': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // phq9Allquestions
  {
    '1edjhtut': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    '7m8dvrvr': {
      'el': 'PHQ-9',
      'en': 'PHQ-9',
    },
    'jifv7hfl': {
      'el': 'Κατάθλιψη',
      'en': 'Depression',
    },
    'uxnhgvgz': {
      'el': 'Σκορ',
      'en': 'Score',
    },
    'y1ioiwj3': {
      'el': 'Απαντήσεις',
      'en': 'Answers',
    },
    'pbu68j98': {
      'el': '1. Μικρό ενδιαφέρον ή λίγη απόλαυση στις δραστηριότητές μου.',
      'en': '1. Little interest or enjoyment in my activities.',
    },
    'uydiamw2': {
      'el': '2. Νιώθετε καταβεβλημένος(η), καταθλιμμένος(η) ή απελπισμένος(η).',
      'en': '2. You feel down, depressed, or hopeless.',
    },
    'quxc80jy': {
      'el':
          '3. Έχετε πρόβλημα να αποκοιμηθείτε ή να συνεχίσετε τον ύπνο σας ή κοιμάστε υπερβολικά.',
      'en':
          '3. You have trouble falling or staying asleep, or you sleep excessively.',
    },
    '78zxs554': {
      'el': '4. Νιώθετε κουρασμένος(η) ή έχετε λίγη ενέργεια.',
      'en': '4. You feel tired or have little energy.',
    },
    '3bipqmer': {
      'el': '5. Έχετε λίγη όρεξη ή τρώτε υπερβολικά.',
      'en': '5. You have little appetite or eat too much.',
    },
    'hcowh9o2': {
      'el':
          '6. Νιώθετε άσχημα για τον εαυτό σας ή ότι έχετε αποτύχει ή ότι έχετε απογοητεύσει τον εαυτό σας ή την οικογένειά σας.',
      'en':
          '6. You feel bad about yourself or that you have failed or that you have disappointed yourself or your family.',
    },
    '7yi9ek4h': {
      'el':
          '7. Έχετε πρόβλημα συγκέντρωσης σε κάποιες ενέργειες, όπως όταν διαβάζετε την εφημερίδα ή όταν παρακολουθείτε τηλεόραση.',
      'en':
          '7. You have trouble concentrating on certain activities, such as when reading the newspaper or watching television.',
    },
    '28mqmhsn': {
      'el':
          '8. Κινείστε ή μιλάτε τόσο αργά που άλλοι άνθρωποι θα το παρατηρούσαν; Ή το αντίθετο, είστε τόσο ανήσυχος(η) ή νευρικός(ή), που κινείστε πολύ περισσότερο από το συνηθισμένο.',
      'en':
          '8. Do you move or speak so slowly that other people would notice? Or conversely, are you so restless or nervous that you move much more than usual.',
    },
    '2qep0rot': {
      'el':
          '9. Σκεπτόσαστε ότι θα ήταν καλύτερα αν είχατε πεθάνει ή σκέφτεστε να προκαλέσετε κακό στον εαυτό σας με κάποιο τρόπο.',
      'en':
          '9. You have thought that it would be better if you were dead or are considering harming yourself in some way.',
    },
    'oaelg2ew': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // gad7Allquestions
  {
    't14uebri': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    '2hef9uxi': {
      'el': 'GAD-7',
      'en': 'GAD-7',
    },
    '6u8zwy5l': {
      'el': 'Άγχος',
      'en': 'Stress',
    },
    'laoxqjzm': {
      'el': 'Σκορ',
      'en': 'Score',
    },
    'hnao2uin': {
      'el': 'Απαντήσεις',
      'en': 'Answers',
    },
    'tl9x8xj8': {
      'el': '1. Νιώθω νευρικός, αγχωμένος ή σε ένταση.',
      'en': '1. I feel nervous, stressed, or tense.',
    },
    'xgeb6ul0': {
      'el': '2. Δεν μπορώ να σταματήσω ή να ελέγξω την ανησυχία μου.',
      'en': '2. I can\'t stop or control my worrying.',
    },
    'r4cgllyr': {
      'el': '3. Ανησυχώ υπερβολικά για διάφορα πράγματα.',
      'en': '3. I worry excessively about various things.',
    },
    '5ptgs704': {
      'el': '4. Δυσκολεύομαι να χαλαρώσω.',
      'en': '4. I have a hard time relaxing.',
    },
    'lgbmkrzv': {
      'el': '5. Είμαι τόσο ανήσυχος που δυσκολεύομαι να καθίσω ήσυχος.',
      'en': '5. I am so restless that I have difficulty sitting still.',
    },
    'zcx69aeo': {
      'el': '6. Εκνευρίζομαι ή ενοχλούμαι εύκολα.',
      'en': '6. I get irritated or annoyed easily.',
    },
    '2ogq76eu': {
      'el': '7. Φοβάμαι ότι κάτι κακό θα συμβεί.',
      'en': '7. I am afraid that something bad will happen.',
    },
    'eozq6ubf': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // pcl9Allquestions
  {
    'nxaexsqy': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'no7m9lx8': {
      'el': 'PCL-7',
      'en': 'PCL-7',
    },
    '2v2q24sb': {
      'el': 'Ιδεοψυχαναγκασμός',
      'en': 'Obsession',
    },
    'ad8hq5ah': {
      'el': 'Σκορ',
      'en': 'Score',
    },
    '47232acm': {
      'el': 'Απαντήσεις',
      'en': 'Answers',
    },
    '38lt51nr': {
      'el':
          '1. Επαναλαμβανόμενες, ενοχλητικές και ανεπιθύμητες αναμνήσεις του τραυματικού γεγονότος.',
      'en':
          '1. Recurrent, intrusive, and unwanted memories of the traumatic event.',
    },
    '7xsqwmog': {
      'el':
          '2. Επαναλαμβανόμενοι ενοχλητικοί εφιάλτες σχετικά με το τραυματικό γεγονός.',
      'en': '2. Recurrent disturbing nightmares about the traumatic event.',
    },
    'bheh5x9s': {
      'el':
          '3. Να αισθάνεσαι ή να ενεργείς ξαφνικά σαν να συμβαίνει ξανά το τραυματικό γεγονός.',
      'en':
          '3. Suddenly feeling or acting as if the traumatic event is happening again.',
    },
    'zqmpsygd': {
      'el':
          '4. Έντονη συναισθηματική αναστάτωση όταν κάτι σου θυμίζει το τραυματικό γεγονός.',
      'en':
          '4. Intense emotional distress when something reminds you of the traumatic event.',
    },
    'cpyrrpis': {
      'el':
          '5. Έντονες σωματικές αντιδράσεις όταν κάτι σου θυμίζει το τραυματικό γεγονός (π.χ. ταχυκαρδία, δυσκολία στην αναπνοή, εφίδρωση).',
      'en':
          '5. Intense physical reactions when something reminds you of the traumatic event (e.g., rapid heartbeat, difficulty breathing, sweating).',
    },
    'pnwkraer': {
      'el':
          '6. Αποφυγή σκέψεων, αναμνήσεων ή συναισθημάτων που σχετίζονται με το τραυματικό γεγονός.',
      'en':
          '6. Avoidance of thoughts, memories, or feelings related to the traumatic event.',
    },
    '3id4bng6': {
      'el':
          '7. Αποφυγή ανθρώπων, τόπων, αντικειμένων, δραστηριοτήτων ή καταστάσεων που σου θυμίζουν το τραυματικό γεγονός.',
      'en':
          '7. Avoiding people, places, objects, activities or situations that remind you of the traumatic event.',
    },
    'shu8881g': {
      'el': '8. Δυσκολία να θυμηθείς σημαντικά μέρη του τραυματικού γεγονότος.',
      'en': '8. Difficulty remembering important parts of the traumatic event.',
    },
    'yugs00gi': {
      'el':
          '9. Έντονες αρνητικές πεποιθήσεις για τον εαυτό σου, τους άλλους ή τον κόσμο.',
      'en': '9. Strong negative beliefs about yourself, others, or the world.',
    },
    'm2hah0ba': {
      'el':
          '10. Να κατηγορείς τον εαυτό σου ή κάποιον άλλο για όσα συνέβησαν. ',
      'en': '10. Blaming yourself or someone else for what happened.',
    },
    's29dd8w8': {
      'el':
          '11. Έντονα αρνητικά συναισθήματα, όπως φόβος, τρόμος, θυμός, ενοχές ή ντροπή.',
      'en':
          '11. Intense negative emotions, such as fear, terror, anger, guilt, or shame.',
    },
    '6cdhcvtk': {
      'el':
          '12. Απώλεια ενδιαφέροντος για δραστηριότητες που παλαιότερα απολάμβανες.',
      'en': '12. Loss of interest in activities you previously enjoyed.',
    },
    'xovshy6p': {
      'el': '13. Να νιώθεις απομακρυσμένος/η ή αποκομμένος/η από τους άλλους.',
      'en': '13. Feeling distant or cut off from others.',
    },
    'zxd9g1nz': {
      'el': '14. Δυσκολία να νιώσεις θετικά συναισθήματα, όπως χαρά ή αγάπη.',
      'en': '14. Difficulty feeling positive emotions, such as joy or love.',
    },
    'uvb154sr': {
      'el': '15. Ευερεθιστότητα, ξεσπάσματα θυμού ή επιθετική συμπεριφορά.',
      'en': '15. Irritability, outbursts of anger, or aggressive behavior.',
    },
    'usze79sm': {
      'el':
          '16. Ανάληψη υπερβολικών κινδύνων ή συμπεριφορών που θα μπορούσαν να σε βλάψουν. ',
      'en':
          '16. Taking excessive risks or engaging in behaviors that could harm you.',
    },
    'hl2ywsd9': {
      'el':
          '17. Υπερεπαγρύπνηση ή συνεχής αίσθηση ότι πρέπει να είσαι σε επιφυλακή. ',
      'en':
          '17. Hypervigilance or a constant feeling of having to be on guard.',
    },
    'xsb0d082': {
      'el': '18. Να τρομάζεις ή να ξαφνιάζεσαι εύκολα.',
      'en': '18. Being easily startled or startled.',
    },
    '1431lt4y': {
      'el': '19. Δυσκολία συγκέντρωσης.',
      'en': '19. Difficulty concentrating.',
    },
    'zr13kt46': {
      'el': '20. Δυσκολία να αποκοιμηθείς ή να παραμείνεις κοιμισμένος/η.',
      'en': '20. Difficulty falling asleep or staying asleep.',
    },
    'hkzzzsrb': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // conversationThread
  {
    'p6ksg78z': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    '7aarxrd8': {
      'el': 'Chatbot: ',
      'en': 'Chatbot: ',
    },
    'bh6kcytk': {
      'el': 'Θεραπευόμενος: ',
      'en': 'Patient:',
    },
    'aoqm5daf': {
      'el': 'ΑΙ σύνοψη',
      'en': 'AI summary',
    },
    '4dkc0kfw': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // therapistUniqueNote
  {
    'kvx0kokt': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    '4xgqceb8': {
      'el': 'Τίτλος',
      'en': 'Title',
    },
    'bw29qkv9': {
      'el': 'TextField',
      'en': 'TextField',
    },
    't3i4h2d3': {
      'el': 'Κυρίως σώμα',
      'en': 'Main body',
    },
    'zr24jij8': {
      'el': 'TextField',
      'en': 'TextField',
    },
    'qtwdg5ya': {
      'el': 'Αποθήκευση',
      'en': 'Save',
    },
    'mjakppk1': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // therapistNotes
  {
    'aj57ns53': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'xuf9wv6y': {
      'el': 'Δημιουργία νέας σημείωσης',
      'en': 'Create a new note',
    },
    'b0nqbuxw': {
      'el': ' ',
      'en': '',
    },
    'd0fk57ve': {
      'el': 'Τίτλος',
      'en': 'Title',
    },
    'q6zol8zt': {
      'el': 'Ο τίτλος ειναι απαραίτητος',
      'en': 'The title is required.',
    },
    'lunk0w18': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    '1f80ln2a': {
      'el': 'Κυρίως σώμα',
      'en': 'Main body',
    },
    'l6cgaoor': {
      'el': 'Αυτό το πεδίο ειναι απαραίτητο',
      'en': 'This field is required.',
    },
    '395v3jhk': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'g9byw76p': {
      'el': 'Καθαρισμός',
      'en': 'Clean',
    },
    '5s3xnerr': {
      'el': 'Αποθήκευση',
      'en': 'Save',
    },
    'vpx0b7l3': {
      'el': 'Αποθηκευμένες σημειώσεις',
      'en': 'Saved notes',
    },
    'fmlxqjf8': {
      'el': 'Διαγραφή όλων',
      'en': 'Delete all',
    },
    'tbznjtz0': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // patientUniqueNote
  {
    '6fzyejr0': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    '19igwn4p': {
      'el': 'Created at:',
      'en': 'Created at:',
    },
    'zk5y16v6': {
      'el': 'Updated at:',
      'en': 'Updated at:',
    },
    '7r7ghli0': {
      'el': 'Τίτλος',
      'en': 'Title',
    },
    '46ikvd1i': {
      'el': 'Κυρίως σώμα',
      'en': 'Main body',
    },
    'evdkq9p9': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // mainPage
  {
    'hlhxglvn': {
      'el': 'Καλώς ήρθες, ',
      'en': 'Welcome,',
    },
    'zzjk8rzg': {
      'el': ' ',
      'en': '',
    },
    'slxuyl79': {
      'el': ' ',
      'en': '',
    },
    'acj2r26i': {
      'el': 'Therapist Name',
      'en': 'Therapist Name',
    },
    '196lgu0w': {
      'el': 'Επισκόπηση της ημέρας σας.',
      'en': 'Overview of your day.',
    },
    '0loqc746': {
      'el': 'Ειδοποιήσεις',
      'en': 'Notifications',
    },
    'efb2pgv0': {
      'el': '  ',
      'en': '',
    },
    'vl13p31p': {
      'el': 'νέοι ασθενείς αντιστοιχίστηκαν.',
      'en': 'new patients were matched.',
    },
    'l4lun5ar': {
      'el': 'Προγραμματισμένη συνεδρία',
      'en': 'Scheduled session',
    },
    'ckw46mwt': {
      'el': ' ',
      'en': '',
    },
    'v8y7nywq': {
      'el': ' -  45 λεπτά',
      'en': ' - 45 minutes',
    },
    '54yojr20': {
      'el': 'Πληροφορίες ασθενούς',
      'en': 'Patient information',
    },
    '6zspyaq6': {
      'el': 'Συνομιλήστε με τον ασθενή',
      'en': 'Talk to the patient',
    },
    'xz0nwli3': {
      'el': 'Είσοδος στη συνεδρία',
      'en': 'Enter session',
    },
    'fgxb2qvv': {
      'el': 'Ακύρωση',
      'en': 'Cancel',
    },
    'e29c5klg': {
      'el': 'Αλλαγή',
      'en': 'Reschedule',
    },
    '1xaafrib': {
      'el': 'Ανάκληση αλλαγής',
      'en': 'Undo Reschedule',
    },
    'q58q61be': {
      'el': 'Προσεχή Ραντεβού ',
      'en': 'Upcoming Appointments',
    },
    'eqjlsodj': {
      'el': 'Προσεχή Ραντεβού ',
      'en': 'Upcoming Appointments',
    },
    'j9cstkvv': {
      'el': 'Το επόμενο ραντεβού σας',
      'en': 'Your next appointment',
    },
    '3lt1e8ok': {
      'el': '45 λεπτά',
      'en': '45 minutes',
    },
    'ac5hld9j': {
      'el': ' ',
      'en': '',
    },
    'mun6uimn': {
      'el': 'Πληροφορίες ασθενούς',
      'en': 'Patient information',
    },
    'nchoduks': {
      'el': 'Συνομιλήστε με τον ασθενή',
      'en': 'Talk to the patient',
    },
    '114z1lro': {
      'el': 'Ακύρωση',
      'en': 'Cancel',
    },
    '0fouz743': {
      'el': 'Αλλαγή',
      'en': 'Reschedule',
    },
    'rwazu3ab': {
      'el': 'Ανάκληση αλλαγής',
      'en': 'Undo Reschedule',
    },
    '89x8i0bw': {
      'el': 'Δείτε όλα τα ραντεβού',
      'en': 'See all appointments',
    },
    '6w7j15ck': {
      'el': 'test button ',
      'en': 'test button',
    },
    'eymjpyiw': {
      'el': 'Νέες Αντιστοιχίσεις Ασθενών',
      'en': 'New Patient Matchings',
    },
    'zxe018o1': {
      'el': 'Ε',
      'en': 'E',
    },
    '3rkg01n4': {
      'el': ' ',
      'en': '',
    },
    '4lu4b8x1': {
      'el': 'Γιώργος Νικολάου',
      'en': 'George Nikolaou',
    },
    'fpqsrlw9': {
      'el': 'Πληροφορίες ασθενούς',
      'en': 'Patient information',
    },
    'chxhwm1b': {
      'el': 'Συνομιλήστε με τον ασθενή',
      'en': 'Talk to the patient',
    },
    'gpvf8cck': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // schedulePage
  {
    'yncrlg6q': {
      'el': 'Πρόγραμμα',
      'en': 'Program',
    },
    'ykplxzg8': {
      'el': 'Όλα τα προσεχή ραντεβού σας.',
      'en': 'All your upcoming appointments.',
    },
    'q7896jjv': {
      'el': 'Διαμόρφωση προγράμματος',
      'en': 'Program configuration',
    },
    'w3wc8inv': {
      'el': 'Φίλτρο ημερομηνίας',
      'en': 'Date filter',
    },
    't6m6fx0g': {
      'el': 'Φίλτρο email / τηλέφωνο:',
      'en': 'Email/phone filter:',
    },
    'icetb6vn': {
      'el': 'Email',
      'en': 'E-mail',
    },
    'pue24tpn': {
      'el': 'Τηλ',
      'en': 'Tel.',
    },
    'bjuo21ul': {
      'el': ' ',
      'en': '',
    },
    'kzc83are': {
      'el': 'Πληροφορίες ασθενούς',
      'en': 'Patient information',
    },
    's96jyygw': {
      'el': 'Συνομιλήστε με τον ασθενή',
      'en': 'Talk to the patient',
    },
    'avhm1pfo': {
      'el': 'Ακύρωση',
      'en': 'Cancel',
    },
    'k3pxssnu': {
      'el': 'Αλλαγή',
      'en': 'Reschedule',
    },
    'xvcxul0x': {
      'el': 'Ανάκληση αλλαγής',
      'en': 'Undo Reschedule',
    },
    'ncrieyd9': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // patientChatPage
  {
    'qe78c7um': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'dvjffumg': {
      'el': 'Συνομιλήσε με τον',
      'en': 'Chat with him/her',
    },
    '3k9le51f': {
      'el': ' ',
      'en': '',
    },
    '6fgz1ywc': {
      'el': ' ',
      'en': '',
    },
    'sn3tgb1a': {
      'el': 'Συνομιλησε με αυτον',
      'en': 'Talk to him/her.',
    },
    'hs9k2rfx': {
      'el':
          'Η συνομιλία δεν είναι πλέον διαθέσιμη, καθώς ο ασθενής άλλαξε θεραπευτή.',
      'en':
          'The chat is no longer available as the patient has changed therapists.',
    },
    '4qlkn9w4': {
      'el': 'Γράψτε ένα μύνημα...',
      'en': 'Write a message...',
    },
    'sns3xaj7': {
      'el': 'Πληκτρολογήστε πρώτα ένα μύνημα',
      'en': 'Type a message first.',
    },
    'qpa0sry8': {
      'el': 'Please choose an option from the dropdown',
      'en': 'Please choose an option from the dropdown',
    },
    'iwlpiyfb': {
      'el': '',
      'en': '',
    },
    'kue1ntqq': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // patientSessionHistory
  {
    '8kfgvn0x': {
      'el': 'Ιστορικό συνεδριών για τον',
      'en': 'Session history for',
    },
    '10mj7wt2': {
      'el': ' ',
      'en': '',
    },
    'rztnzeoc': {
      'el': ' ',
      'en': '',
    },
    'ijma1dda': {
      'el': 'Απομαγνητοφώνηση',
      'en': 'Transcription',
    },
    'cmtjf9cs': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // transciptionPage
  {
    'z9xpzbps': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'auywp3eo': {
      'el': 'Ημερομηνια: ',
      'en': 'Date:',
    },
    'gtoz596i': {
      'el': 'Ωρα: ',
      'en': 'Time:',
    },
    'krqppj1i': {
      'el': 'Όνομα θεραπευόμενου:',
      'en': 'Patient\'s name:',
    },
    'opktf5zj': {
      'el': ' ',
      'en': '',
    },
    '7dmdf8o8': {
      'el': ' ',
      'en': '',
    },
    '79vwdoju': {
      'el': 'Εξαγωγή συνομιλίας',
      'en': 'Export conversation',
    },
    'cpfu72g7': {
      'el': 'Αναλυτής ΑΙ',
      'en': 'AI Analyst',
    },
    '2v0x5pbk': {
      'el': 'Θεραπευτής:',
      'en': 'Therapist:',
    },
    'r5f1p7h8': {
      'el': ' ',
      'en': '',
    },
    'p37c3ehf': {
      'el': 'Θεραπευτής: ',
      'en': 'Therapist:',
    },
    'r81qnoj1': {
      'el': 'Θεραπευόμενος:',
      'en': 'Treated:',
    },
    '212ijgyw': {
      'el': ' ',
      'en': '',
    },
    'vifvwbro': {
      'el': 'Θεραπευτής: ',
      'en': 'Therapist:',
    },
    'ej5e78gk': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // transcriptionAIAnalysis
  {
    '2fapx12t': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'rbk1m06o': {
      'el': 'Ανάλυση συνεδρίας με βοηθό ΑΙ',
      'en': 'Session analysis with AI assistant',
    },
    'akpfetu2': {
      'el': 'Προηγούμενες αναλύσεις',
      'en': 'Previous analyses',
    },
    'qyckybmm': {
      'el': 'Συμπερίληψη σημειώσεων:',
      'en': 'Including notes:',
    },
    'dbnul0jg': {
      'el': 'Ανάλυση συνεδρίας',
      'en': 'Session analysis',
    },
    '4ycgm8t4': {
      'el': 'Nέα ανάλυση',
      'en': 'New analysis',
    },
    'd8de44m2': {
      'el': 'Έχετε ακόμα ',
      'en': 'Do you still have',
    },
    'xjucor9b': {
      'el': ' ',
      'en': '',
    },
    'ygs8kqaz': {
      'el': 'από ',
      'en': 'from',
    },
    'g9cxlc7z': {
      'el': 'τις 35 αναλύσεις',
      'en': 'the 35 analyses',
    },
    '8q8p21pf': {
      'el': 'Hello World',
      'en': 'Hello World',
    },
    'dkzxh28r': {
      'el': 'Δεν υπάρχουν ακόμα αναλύσεις',
      'en': 'There are no analyses yet.',
    },
    'ctky1d3t': {
      'el': 'Δημιουργία νέας ανάλυσης',
      'en': 'Create a new analysis',
    },
    'j2kc90x0': {
      'el': 'Οδηγίες ανάλυσης',
      'en': 'Analysis instructions',
    },
    'erzrpvde': {
      'el': 'Γράψτε τις δικές σας οδηγίες για ανάλυση...',
      'en': 'Write your own instructions for analysis...',
    },
    'zdegenas': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // chatboInstructionsPage
  {
    '9zwfxds0': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'cjlxduv7': {
      'el': 'Οδηγίες προς το chatbot',
      'en': 'Instructions to the chatbot',
    },
    '31bmsvag': {
      'el': 'Οδηγίες ΑΙ',
      'en': 'AI Instructions',
    },
    'twp5mni7': {
      'el': 'Γράψε εδώ τις οδηγίες σου προς το chatbot...',
      'en': 'Write your instructions to the chatbot here...',
    },
    'kq7a2zwk': {
      'el': 'Έγκριση',
      'en': 'Approve',
    },
    'vg80sxx8': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // previousAIAnalyses
  {
    'jj1hje10': {
      'el': 'Πίσω',
      'en': 'Back',
    },
    'x291pzd2': {
      'el': 'Προηγούμενες αναλύσεις συνεδρίας',
      'en': 'Previous session analyses',
    },
    'u1vcj0qd': {
      'el': 'Home',
      'en': 'Home',
    },
  },
  // MainPageButton
  {
    'a4ksvesl': {
      'el': 'Αρχική',
      'en': 'Home',
    },
  },
  // AccountSettings
  {
    'ju1j35bo': {
      'el': 'Ρυθμίσεις λογαριασμού',
      'en': 'Account settings',
    },
  },
  // Profile
  {
    'bkggfy6n': {
      'el': 'Προφίλ',
      'en': 'Profile',
    },
  },
  // Patients
  {
    'jzetflt7': {
      'el': 'θεραπευόμενοι',
      'en': 'Patients',
    },
  },
  // Schedule
  {
    'hhlglc0x': {
      'el': 'Πρόγραμμα',
      'en': 'Program',
    },
  },
  // History
  {
    'm7acpnsx': {
      'el': 'Ιστορικό',
      'en': 'History',
    },
  },
  // Statistics
  {
    'uev8q7fa': {
      'el': 'Στατιστικά',
      'en': 'Statistics',
    },
  },
  // Support
  {
    'vysbmh6r': {
      'el': 'Υποστήριξη',
      'en': 'Support',
    },
  },
  // therapistsDrawer
  {
    'rqzyf230': {
      'el': 'MindOs-Therapia',
      'en': 'MindOs Therapy',
    },
    'w9y6tsw2': {
      'el': 'Πλατφόρμα θεραπευτή',
      'en': 'Therapist platform',
    },
    'hyjpbiyb': {
      'el': '',
      'en': '',
    },
    '79scdqhu': {
      'el': 'Search...',
      'en': '',
    },
    'aociekat': {
      'el': 'EL-Ελληνικά',
      'en': 'GR-Greek',
    },
    'cyqm4nxk': {
      'el': 'EN-Αγγλικά',
      'en': 'EN-English',
    },
  },
  // TherapistDeleteRequest
  {
    'o9aocv9h': {
      'el':
          'Είστε σίγουρος ότι θέλετε να\nδιαγράψετε όλες αυτόν \nτον λογαριασμό?',
      'en': 'Are you sure you want to delete all of this account?',
    },
    '9re2pn8o': {
      'el': 'Όχι',
      'en': 'No',
    },
    'fp649f5a': {
      'el': 'Ναι',
      'en': 'Yes',
    },
  },
  // noExceptionsList
  {
    'ajvu213e': {
      'el': 'Καμία εξαίρεση αποθηκευμένη',
      'en': 'No exceptions saved',
    },
  },
  // noChatbotConversations
  {
    'r6es1150': {
      'el': 'Ο χρήστης δεν έχει ξεκινήσει κάποια συζήτηση με το chatbot',
      'en': 'The user has not started a conversation with the chatbot.',
    },
  },
  // deleteAllNotes
  {
    'cgrl2vk7': {
      'el': 'Είστε σίγουρος/ρη οτι θέλετε να διαγράψετε όλες τις σημειώσεις',
      'en': 'Are you sure you want to delete all notes?',
    },
    '3xqksg3j': {
      'el': 'Όχι',
      'en': 'No',
    },
    '1otltjb0': {
      'el': 'Ναι',
      'en': 'Yes',
    },
  },
  // noJournal
  {
    'lk2wa10c': {
      'el': 'Ο χρήστης δεν έχει ξεκινήσει κάποιο Journal',
      'en': 'The user has not started a Journal.',
    },
  },
  // patientNoNotes
  {
    'j27ene5g': {
      'el': 'Δεν υπάρχουν σημειώσεις για αυτόν τον θεραπευόμενο',
      'en': 'There are no notes for this patient.',
    },
  },
  // noBookedSessions
  {
    'gmho1pgu': {
      'el': 'Δεν υπάρχουν άλλα προγραμματισμένα ραντεβού.',
      'en': 'There are no other scheduled appointments.',
    },
  },
  // calendarFilter
  {
    'sci8755u': {
      'el': 'Επιλέξτε μια ημερομηνία',
      'en': 'Choose a date',
    },
    '82vraby1': {
      'el': 'Εφαρμογή',
      'en': 'Application',
    },
  },
  // cancelTherapistSessionDialogue
  {
    '1nmipg6v': {
      'el': 'Θέλετε να ακυρώσετε αυτή τη συνεδρία;',
      'en': 'Do you want to cancel this session?',
    },
    '2mm6g6tg': {
      'el': 'Ημερομηνία:',
      'en': 'Date:',
    },
    'bo799e2e': {
      'el': ' ',
      'en': '',
    },
    's6pky7lq': {
      'el': 'Θέλετε να ακυρώσετε αυτή τη συνεδρία;',
      'en': 'Do you want to cancel this session?',
    },
    '8v8oc332': {
      'el': 'Ώρα:',
      'en': 'Time:',
    },
    '55kfkrxs': {
      'el': ' ',
      'en': '',
    },
    '5d9vjn2r': {
      'el': 'Θέλετε να ακυρώσετε αυτή τη συνεδρία;',
      'en': 'Do you want to cancel this session?',
    },
    '7dkucjmg': {
      'el': 'Επιστροφή',
      'en': 'Return',
    },
    '2i4wkibo': {
      'el': 'Ακύρωση',
      'en': 'Cancel',
    },
  },
  // proposeRescheduleDialogue
  {
    'oghn59ot': {
      'el': 'Ακυρωσή',
      'en': '',
    },
    'kksjwa6s': {
      'el': 'Προτείνετε ημερομηνία και ώρα αλλαγής',
      'en': 'Suggest a change date and time',
    },
    'lta5veqa': {
      'el': 'Επιλέξτε ώρα',
      'en': 'Select time',
    },
    'ct7tu3lj': {
      'el': 'Παρακαλώ επιλέξτε ώρα',
      'en': 'Please select a time.',
    },
    'azv6mauc': {
      'el': 'Αποστολή πρότασης',
      'en': 'Send proposal',
    },
  },
  // withdrawRescheduleDialogue
  {
    'wbuecd1z': {
      'el': 'Είστε σίγουρος ότι θέλετε να ανακαλέσετε αυτή την αλλαγή ?',
      'en': 'Are you sure you want to revert this change?',
    },
    'smjfwhdf': {
      'el':
          'Η συνεδρία θα πραγματοποιηθεί στην αρχική ημερομηνία και ώρα που επιλέξατε',
      'en':
          'The session will take place on the original date and time you selected.',
    },
    '0720k7l2': {
      'el': 'Ημερομηνία:',
      'en': 'Date:',
    },
    'avag5ahd': {
      'el': ' ',
      'en': '',
    },
    'p42sjuki': {
      'el': 'Ώρα: ',
      'en': 'Time:',
    },
    'k01q5jl0': {
      'el': ' ',
      'en': '',
    },
    '5xukf6fm': {
      'el': 'Hello World',
      'en': 'Hello World',
    },
    '4wqhcb02': {
      'el': 'Επιστροφή',
      'en': 'Return',
    },
    'x7w66zla': {
      'el': 'Ανάκληση',
      'en': 'Reschedule',
    },
  },
  // noHistoryComponent
  {
    '8aax2w2x': {
      'el': 'Δεν υπάρχει ιστορικό',
      'en': 'There is no history.',
    },
  },
  // noNewMatches
  {
    'g6cram1c': {
      'el': 'Δεν υπάρχουν νέες αντιστοιχήσεις',
      'en': 'There are no new matches.',
    },
  },
  // patientNoSessions
  {
    'fceqetvm': {
      'el': 'Ο θεραπευομενος δεν εχει πραγματοποιησει συνεδριες ακομα',
      'en': 'The patient has not had any sessions yet.',
    },
  },
  // deletePreviousAnalysis
  {
    'm7kdk2vk': {
      'el': 'Είσαι σίγουρος ότι θέλεις να διαγράψεις αυτή την ανάλυση?',
      'en': 'Are you sure you want to delete this analysis?',
    },
    '7g8mmqjt': {
      'el': 'Όχι',
      'en': 'No',
    },
    '67awe1rd': {
      'el': 'Ναι',
      'en': 'Yes',
    },
  },
  // emptyPreviousAnalyses
  {
    'lpqfl0rn': {
      'el': 'Δεν υπαρχουν προηγουμενες αναλυσεις για αυτη την συνεδρια',
      'en': 'There are no previous analyses for this session.',
    },
  },
  // Miscellaneous
  {
    '8erfgrfb': {
      'el':
          'This app requires access to your camera for therapy video calls and uploading a profile photo.',
      'en':
          'This app requires access to your camera for therapy video calls and uploading a profile photo.',
    },
    'ecsgy5qk': {
      'el':
          'This app requires access to your photo library to upload a profile photo.',
      'en':
          'This app requires access to your photo library to upload a profile photo.',
    },
    'wnniz8it': {
      'el':
          'This app requires access to your microphone for therapy video calls.',
      'en':
          'This app requires access to your microphone for therapy video calls.',
    },
    '7up1ylnj': {
      'el': '',
      'en': '',
    },
    'fca4osfw': {
      'el': '',
      'en': '',
    },
    'kvya2ldo': {
      'el': '',
      'en': '',
    },
    'equqkgro': {
      'el': '',
      'en': '',
    },
    'zx5arrzt': {
      'el': '',
      'en': '',
    },
    'go2fcqzm': {
      'el': '',
      'en': '',
    },
    'c7gw3nlk': {
      'el': '',
      'en': '',
    },
    '6aqk75ar': {
      'el': '',
      'en': '',
    },
    'n741bksg': {
      'el': '',
      'en': '',
    },
    'lz66iar4': {
      'el': '',
      'en': '',
    },
    '2n1qup74': {
      'el': '',
      'en': '',
    },
    'dxioaebi': {
      'el': '',
      'en': '',
    },
    'oxaubdz0': {
      'el': '',
      'en': '',
    },
    '9551g1tw': {
      'el': '',
      'en': '',
    },
    'y1mneyib': {
      'el': '',
      'en': '',
    },
    'gny51nam': {
      'el': '',
      'en': '',
    },
    '18freqf8': {
      'el': '',
      'en': '',
    },
    '84k6ggsr': {
      'el': '',
      'en': '',
    },
    'gc988q2c': {
      'el': '',
      'en': '',
    },
    '8h8rk13p': {
      'el': '',
      'en': '',
    },
    'r4ldsi9n': {
      'el': '',
      'en': '',
    },
    'jern14aw': {
      'el': '',
      'en': '',
    },
    'r570n8fa': {
      'el': '',
      'en': '',
    },
    'gcbmemb8': {
      'el': '',
      'en': '',
    },
    '6d01uhmj': {
      'el': '',
      'en': '',
    },
    'ujkj2x40': {
      'el': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
