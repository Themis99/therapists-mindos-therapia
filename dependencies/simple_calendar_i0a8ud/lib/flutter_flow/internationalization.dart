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
  // HomePoint
  {
    'o2lktoxl': {
      'el': '•',
      'en': '',
    },
  },
  // CalendarComp
  {
    'e2jnwud0': {
      'el': 'Δευ',
      'en': 'Mon',
    },
    'bmqimpdy': {
      'el': 'Τρί',
      'en': 'Tue',
    },
    'vqdk8pkd': {
      'el': 'Τετ',
      'en': 'Wed',
    },
    '1b6m7sqh': {
      'el': 'Πέμ',
      'en': 'Thu',
    },
    'ry14834c': {
      'el': 'Παρ',
      'en': 'Fri',
    },
    'kamd33uw': {
      'el': 'Σάβ',
      'en': 'Sat',
    },
    '0wund4lc': {
      'el': 'Κυρ',
      'en': 'Sun',
    },
  },
  // Miscellaneous
  {
    '0tm2kcai': {
      'el': 'Schedule',
      'en': '',
    },
    'liies4h7': {
      'el': 'Cancel',
      'en': '',
    },
    '4s89k9l4': {
      'el': 'Email Address',
      'en': '',
    },
    'j3kh5i6g': {
      'el': 'Enter your email...',
      'en': '',
    },
    'j1ezlokf': {
      'el': 'Any further details needed?',
      'en': '',
    },
    'na4mn4nw': {
      'el': '',
      'en': '',
    },
    'juu2zfqx': {
      'el': '',
      'en': '',
    },
    '1vtgrk08': {
      'el': '',
      'en': '',
    },
    'd3wbpd37': {
      'el': '',
      'en': '',
    },
    'taiupybf': {
      'el': '',
      'en': '',
    },
    'y33yflzk': {
      'el': '',
      'en': '',
    },
    'tuph76ve': {
      'el': '',
      'en': '',
    },
    'z6ic0xdt': {
      'el': '',
      'en': '',
    },
    'oygchpg9': {
      'el': '',
      'en': '',
    },
    'n74lle52': {
      'el': '',
      'en': '',
    },
    'egjcxc42': {
      'el': '',
      'en': '',
    },
    'loc33c0k': {
      'el': '',
      'en': '',
    },
    '7opaa7rq': {
      'el': '',
      'en': '',
    },
    'j6zpibo7': {
      'el': '',
      'en': '',
    },
    'bguotffh': {
      'el': '',
      'en': '',
    },
    'lo7wo2kq': {
      'el': '',
      'en': '',
    },
    '8zfs255q': {
      'el': '',
      'en': '',
    },
    '2x4yu0tu': {
      'el': '',
      'en': '',
    },
    'g9618pfy': {
      'el': '',
      'en': '',
    },
    'nilhv26z': {
      'el': '',
      'en': '',
    },
    't4vqeo3s': {
      'el': '',
      'en': '',
    },
    'qehwp4ii': {
      'el': '',
      'en': '',
    },
    'gxhz77ud': {
      'el': '',
      'en': '',
    },
    'ryb8d622': {
      'el': '',
      'en': '',
    },
    'wgk1gkyy': {
      'el': '',
      'en': '',
    },
    'txpi7a39': {
      'el': '',
      'en': '',
    },
    'q14y262q': {
      'el': '',
      'en': '',
    },
    'xvcwjwsm': {
      'el': '',
      'en': '',
    },
  },
].reduce((a, b) => a..addAll(b));
