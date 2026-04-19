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

  static List<String> languages() => ['en', 'he', 'ru'];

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
    String? enText = '',
    String? heText = '',
    String? ruText = '',
  }) =>
      [enText, heText, ruText][languageIndex] ?? '';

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
  // HomePage
  {
    'cuwuzz0y': {
      'en': 'Location',
      'he': '',
      'ru': '',
    },
    '9w7iqatz': {
      'en': 'Search',
      'he': '',
      'ru': '',
    },
    'm191ujzc': {
      'en': 'Beauty at \nYour Fingertips',
      'he': '',
      'ru': '',
    },
    'hrb419r3': {
      'en': 'Book now',
      'he': '',
      'ru': '',
    },
    '35sbuz5v': {
      'en': 'Recommended',
      'he': '',
      'ru': '',
    },
    '22mziyn3': {
      'en': 'See all',
      'he': '',
      'ru': '',
    },
    '8ysxpz0l': {
      'en': 'Categories',
      'he': '',
      'ru': '',
    },
    'dl4ew4nf': {
      'en': 'Near you',
      'he': '',
      'ru': '',
    },
    'nmzoc2m3': {
      'en': 'See all',
      'he': '',
      'ru': '',
    },
    's0miqw0f': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Steps
  {
    'xq84s1ja': {
      'en': 'Book Beauty Services Instantly',
      'he': '',
      'ru': '',
    },
    'sgbzkfft': {
      'en':
          'Find top-rated salons and beauty experts near you — anytime, anywhere.',
      'he': '',
      'ru': '',
    },
    '9d4s1mbp': {
      'en': 'Your Beauty, Your Schedule',
      'he': '',
      'ru': '',
    },
    'zifz9kfi': {
      'en': 'Choose your time and place. At-home or in-salon — it’s your call.',
      'he': '',
      'ru': '',
    },
    'oak1ofz9': {
      'en': 'Verified Beauty Professionals',
      'he': '',
      'ru': '',
    },
    'e2akizww': {
      'en':
          'Only the best — vetted, reviewed, and trusted by thousands of women.',
      'he': '',
      'ru': '',
    },
    'y1501oc4': {
      'en': 'Become a Beauty Pro in One Tap',
      'he': '',
      'ru': '',
    },
    'w0tg67v4': {
      'en':
          'Offer your own services and grow your beauty business — right from your profile.',
      'he': '',
      'ru': '',
    },
    'oj5rm74l': {
      'en': 'Skip',
      'he': '',
      'ru': '',
    },
    'skb16x3p': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Login
  {
    'rsbzqtha': {
      'en': 'Welcome Back!',
      'he': '',
      'ru': '',
    },
    '0m8caepe': {
      'en': 'Login to continue',
      'he': '',
      'ru': '',
    },
    'gvl77jxn': {
      'en': 'Email',
      'he': '',
      'ru': '',
    },
    't1yx4ikg': {
      'en': 'TextField',
      'he': '',
      'ru': '',
    },
    'q6ihujdb': {
      'en': 'client@gmail.com',
      'he': '',
      'ru': '',
    },
    'i1qn00rr': {
      'en': 'Password',
      'he': '',
      'ru': '',
    },
    '49py83yb': {
      'en': '11111111',
      'he': '',
      'ru': '',
    },
    'dc3s8ivw': {
      'en': 'Login',
      'he': '',
      'ru': '',
    },
    'ksdyym6u': {
      'en': 'Login as Provider',
      'he': '',
      'ru': '',
    },
    'knnwkq30': {
      'en': 'Don\'t have an account?',
      'he': '',
      'ru': '',
    },
    '03xnswmo': {
      'en': 'Sign up',
      'he': '',
      'ru': '',
    },
    'hj0fz01e': {
      'en': 'or',
      'he': '',
      'ru': '',
    },
    '71qfly7l': {
      'en': 'Sign in with Apple',
      'he': '',
      'ru': '',
    },
    'uqf45ny3': {
      'en': 'Continue with Google',
      'he': '',
      'ru': '',
    },
    '6hqnp5ck': {
      'en': 'Continue with Facebook',
      'he': '',
      'ru': '',
    },
    'ozwidh05': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Register
  {
    'aokgglpp': {
      'en': 'Create New Account 🔒',
      'he': '',
      'ru': '',
    },
    '354ahizr': {
      'en': 'Create your account in seconds. Your privacy is important to us.',
      'he': '',
      'ru': '',
    },
    'gu4ggkwg': {
      'en': 'Full name',
      'he': '',
      'ru': '',
    },
    'gwkbue17': {
      'en': 'Enter your name',
      'he': '',
      'ru': '',
    },
    '765tz9sg': {
      'en': 'Email',
      'he': '',
      'ru': '',
    },
    'zfsrnhpq': {
      'en': 'TextField',
      'he': '',
      'ru': '',
    },
    'wgxvlnjy': {
      'en': 'client@gmail.com',
      'he': '',
      'ru': '',
    },
    '9oorhyjx': {
      'en': 'Password',
      'he': '',
      'ru': '',
    },
    '121z231l': {
      'en': '11111111',
      'he': '',
      'ru': '',
    },
    '5zczn3g5': {
      'en': 'Sign up',
      'he': '',
      'ru': '',
    },
    'jovdtwm5': {
      'en': 'Already have an account?',
      'he': '',
      'ru': '',
    },
    'bwiqzjv4': {
      'en': 'Sign in',
      'he': '',
      'ru': '',
    },
    '76mslmfj': {
      'en': 'or',
      'he': '',
      'ru': '',
    },
    'u73inn0u': {
      'en': 'Sign in with Apple',
      'he': '',
      'ru': '',
    },
    'ruu6ysu3': {
      'en': 'Continue with Google',
      'he': '',
      'ru': '',
    },
    'illegwpg': {
      'en': 'Continue with Facebook',
      'he': '',
      'ru': '',
    },
    '1zyuhpdf': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Profile
  {
    'stxjz56o': {
      'en': 'Profile',
      'he': '',
      'ru': '',
    },
    'll2xbpqq': {
      'en': 'Hello World',
      'he': '',
      'ru': '',
    },
    '9kvp793g': {
      'en': 'Join as a service provider',
      'he': '',
      'ru': '',
    },
    '4iirjwi3': {
      'en': 'General settings',
      'he': '',
      'ru': '',
    },
    '58o4rpt5': {
      'en': 'Account settings',
      'he': '',
      'ru': '',
    },
    'ttwii2yw': {
      'en': 'Notifications',
      'he': '',
      'ru': '',
    },
    'qp0sow3k': {
      'en': 'Payment methods',
      'he': '',
      'ru': '',
    },
    'x05wfbln': {
      'en': 'Security',
      'he': '',
      'ru': '',
    },
    'zre8evkd': {
      'en': 'Language',
      'he': '',
      'ru': '',
    },
    'j8jqprq2': {
      'en': 'Appearance',
      'he': '',
      'ru': '',
    },
    '9mfzleqt': {
      'en': 'Help center',
      'he': '',
      'ru': '',
    },
    'bomhaomn': {
      'en': 'About App',
      'he': '',
      'ru': '',
    },
    'xvuqjk1v': {
      'en': 'Logout',
      'he': '',
      'ru': '',
    },
    '8bcmua9s': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Favorites
  {
    'psgzne2o': {
      'en': 'Favorites',
      'he': '',
      'ru': '',
    },
    'g4l0a0pt': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // ClientChat
  {
    '8be8n1s5': {
      'en': 'Messages',
      'he': '',
      'ru': '',
    },
    'ur3qp23z': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // SalonDetails
  {
    'kgofwb6x': {
      'en': 'No ratings yet',
      'he': '',
      'ru': '',
    },
    'mnv0jv7k': {
      'en': 'Share',
      'he': '',
      'ru': '',
    },
    'rp3lxc7g': {
      'en': 'Website',
      'he': '',
      'ru': '',
    },
    'w424r2hg': {
      'en': 'Directions',
      'he': '',
      'ru': '',
    },
    'dk2kkr0j': {
      'en': 'Services',
      'he': '',
      'ru': '',
    },
    '4ao836oj': {
      'en': 'See all',
      'he': '',
      'ru': '',
    },
    '52wuzw4m': {
      'en': 'Team',
      'he': '',
      'ru': '',
    },
    'h1jev2pe': {
      'en': 'See all',
      'he': '',
      'ru': '',
    },
    'cfygpye1': {
      'en': 'Reviews',
      'he': '',
      'ru': '',
    },
    'quoromja': {
      'en': 'See all',
      'he': '',
      'ru': '',
    },
    '3rtod52p': {
      'en': 'About',
      'he': '',
      'ru': '',
    },
    '5nnev4uh': {
      'en': 'Opening times',
      'he': '',
      'ru': '',
    },
    'qf8bk3oz': {
      'en': 'Closed',
      'he': '',
      'ru': '',
    },
    '3i6ay7vb': {
      'en': 'You Might Also Like',
      'he': '',
      'ru': '',
    },
    '8d2zy3ao': {
      'en': 'Book now',
      'he': '',
      'ru': '',
    },
    'kx1i2xyy': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // MoreImages
  {
    'drirtcuz': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Notifications
  {
    'axfkstx1': {
      'en': 'Notifications',
      'he': '',
      'ru': '',
    },
    'rauub21g': {
      'en': 'Upcoming Appointment',
      'he': '',
      'ru': '',
    },
    'upih7xiw': {
      'en': '1 June  |  09:00 AM',
      'he': '',
      'ru': '',
    },
    'je55cydo': {
      'en':
          'You have an appointment at Salon Brooklyn  today at 3:00 PM. Be ready to glow!',
      'he': '',
      'ru': '',
    },
    '4ubzd8rs': {
      'en': 'Flash Deal Just for You',
      'he': '',
      'ru': '',
    },
    'vxns9v2j': {
      'en': 'Today  |  11:25 AM',
      'he': '',
      'ru': '',
    },
    '6sfn4u77': {
      'en':
          'Only today: 20% off on manicures at Nail Bliss. Limited slots, book now!',
      'he': '',
      'ru': '',
    },
    'pfm0k5me': {
      'en': 'New Message from Salon',
      'he': '',
      'ru': '',
    },
    '8ni2hfln': {
      'en': '28 March  |  15:48 PM',
      'he': '',
      'ru': '',
    },
    '6k15sfvi': {
      'en':
          'Beauty salon replied to your question. Open chat to check their message.',
      'he': '',
      'ru': '',
    },
    '3lbwtq7c': {
      'en': 'Booking Confirmed!',
      'he': '',
      'ru': '',
    },
    'gvsp0gsw': {
      'en': '2 March  |  14:41 PM',
      'he': '',
      'ru': '',
    },
    '2kmpwsj8': {
      'en':
          'You’re all set! Your appointment with Anna at Luxe Studio is confirmed!',
      'he': '',
      'ru': '',
    },
    'cd5m2xpc': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // EditProfile
  {
    '7r6x54id': {
      'en': 'Edit Profile',
      'he': '',
      'ru': '',
    },
    'hjsab9ve': {
      'en': 'Main information',
      'he': '',
      'ru': '',
    },
    'dc5wkd5u': {
      'en': 'Full Name',
      'he': '',
      'ru': '',
    },
    '6wu0u3gz': {
      'en': 'Enter your full name',
      'he': '',
      'ru': '',
    },
    'aymo7shp': {
      'en': 'Emily Parker',
      'he': '',
      'ru': '',
    },
    '4qrwwl2x': {
      'en': 'Email',
      'he': '',
      'ru': '',
    },
    'bgd6zc7w': {
      'en': 'Emter your email',
      'he': '',
      'ru': '',
    },
    '2jur761z': {
      'en': 'example@domain.com',
      'he': '',
      'ru': '',
    },
    'd75r7134': {
      'en': 'Gender',
      'he': '',
      'ru': '',
    },
    '772mgebb': {
      'en': 'Age',
      'he': '',
      'ru': '',
    },
    '0d3m81ny': {
      'en': 'Enter your age',
      'he': '',
      'ru': '',
    },
    '1ig2ba81': {
      'en': 'Save changes',
      'he': '',
      'ru': '',
    },
    '0euteopl': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // NotificationSettings
  {
    'n4qzipxe': {
      'en': 'Notifications',
      'he': '',
      'ru': '',
    },
    '64u2e916': {
      'en': 'Appointment Notifications',
      'he': '',
      'ru': '',
    },
    'n57nutgs': {
      'en': 'Receive a notification when your booking is confirmed.',
      'he': '',
      'ru': '',
    },
    '37fgtpoe': {
      'en': 'Chat Notifications',
      'he': '',
      'ru': '',
    },
    'c32patd4': {
      'en': 'Receive a notification when you get a new message.',
      'he': '',
      'ru': '',
    },
    'qenlfie7': {
      'en': 'Salon Activity',
      'he': '',
      'ru': '',
    },
    'dmpbfokl': {
      'en': 'Know when your favorite salon adds new services.',
      'he': '',
      'ru': '',
    },
    '4k1u5c4m': {
      'en': 'Offers & Promotions',
      'he': '',
      'ru': '',
    },
    '0zt0ki5h': {
      'en': 'Be the first to know about special discounts.',
      'he': '',
      'ru': '',
    },
    'mb4kc2re': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Security
  {
    'ravy9kfm': {
      'en': 'Security',
      'he': '',
      'ru': '',
    },
    '6lkbrb7y': {
      'en': 'Biometric ID',
      'he': '',
      'ru': '',
    },
    'r47kfsqx': {
      'en': 'Face ID ',
      'he': '',
      'ru': '',
    },
    'df3yso2f': {
      'en': 'Google authenticator (2FA)',
      'he': '',
      'ru': '',
    },
    'gr9lh59i': {
      'en': 'Password',
      'he': '',
      'ru': '',
    },
    'bhesb7mh': {
      'en': 'Set a unique password.',
      'he': '',
      'ru': '',
    },
    'alkn3rwd': {
      'en': 'Set password',
      'he': '',
      'ru': '',
    },
    'zmckqo30': {
      'en': 'Device Management',
      'he': '',
      'ru': '',
    },
    'dq2l3pdm': {
      'en': 'Manage your account on the various devices.',
      'he': '',
      'ru': '',
    },
    'op5s18lp': {
      'en': 'Delete account',
      'he': '',
      'ru': '',
    },
    '7hjkpsaa': {
      'en': 'Erase your account and data for good. Please proceed carefully.',
      'he': '',
      'ru': '',
    },
    'fgdoa25q': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // DeviceManagement
  {
    'rlrd2kqr': {
      'en': 'Security',
      'he': '',
      'ru': '',
    },
    '0tqstmgh': {
      'en': 'Link SheBeauty Desktop by scanning a QR Code',
      'he': '',
      'ru': '',
    },
    'w7zyor0p': {
      'en': 'Link Desktop Device',
      'he': '',
      'ru': '',
    },
    'rj2aut9k': {
      'en': 'This Device',
      'he': '',
      'ru': '',
    },
    'u27iv3n5': {
      'en': 'Iphone 16',
      'he': '',
      'ru': '',
    },
    '40pososi': {
      'en': 'SheBeauty IOS 18',
      'he': '',
      'ru': '',
    },
    'b469jbrn': {
      'en': 'New York, USA * online',
      'he': '',
      'ru': '',
    },
    'lt86py8f': {
      'en': 'Terminate all other sessions',
      'he': '',
      'ru': '',
    },
    'e16d88qo': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Scan
  {
    'npjhnk6p': {
      'en': 'Security',
      'he': '',
      'ru': '',
    },
    'ij1kxq3k': {
      'en': 'Scan QR Code',
      'he': '',
      'ru': '',
    },
    'aezchg9a': {
      'en': 'Scan the QR code below to get connected',
      'he': '',
      'ru': '',
    },
    'kwf0agrf': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Languages
  {
    't7rcaxoq': {
      'en': 'Select language',
      'he': '',
      'ru': '',
    },
    'mb98ej2t': {
      'en': 'Save',
      'he': '',
      'ru': '',
    },
    '3vop99gb': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Appearance
  {
    'a2kvhyni': {
      'en': 'Appearance',
      'he': '',
      'ru': '',
    },
    '737i8npu': {
      'en': 'Light mode',
      'he': '',
      'ru': '',
    },
    'ygb65e71': {
      'en': 'Dark mode',
      'he': '',
      'ru': '',
    },
    'c83ppo9s': {
      'en': 'System mode',
      'he': '',
      'ru': '',
    },
    'nlbtzley': {
      'en': 'Choose your preferred appearance mode for the app.',
      'he': '',
      'ru': '',
    },
    '659uhqga': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // HelpSupport
  {
    '4eu08dz9': {
      'en': 'Help & Support',
      'he': '',
      'ru': '',
    },
    'o5vj0jnj': {
      'en': 'FAQ',
      'he': '',
      'ru': '',
    },
    'k4l3myf8': {
      'en': 'Contact support',
      'he': '',
      'ru': '',
    },
    '3ne4i4a5': {
      'en': 'Privacy Policy',
      'he': '',
      'ru': '',
    },
    'olb1v43m': {
      'en': 'Terms & Conditions',
      'he': '',
      'ru': '',
    },
    'di15iiov': {
      'en': 'Partner',
      'he': '',
      'ru': '',
    },
    '2kxe9llp': {
      'en': 'Feedback',
      'he': '',
      'ru': '',
    },
    '0u8pc5yu': {
      'en': 'Rate us',
      'he': '',
      'ru': '',
    },
    'zu6yug8g': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // FAQ
  {
    'trd84ksx': {
      'en': 'Help & Support',
      'he': '',
      'ru': '',
    },
    'voym7qu2': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // ContactSupport
  {
    '6asg0tw5': {
      'en': 'Contact support',
      'he': '',
      'ru': '',
    },
    'ggkhyk6t': {
      'en': 'Website',
      'he': '',
      'ru': '',
    },
    'aytekgqo': {
      'en': 'Customer support',
      'he': '',
      'ru': '',
    },
    '4y05qmuq': {
      'en': 'Facebook',
      'he': '',
      'ru': '',
    },
    'bbrptsq1': {
      'en': 'Whatsapp',
      'he': '',
      'ru': '',
    },
    'sus8hofi': {
      'en': 'Telegram',
      'he': '',
      'ru': '',
    },
    'ca6gkwhw': {
      'en': 'Instagram',
      'he': '',
      'ru': '',
    },
    '7af224dt': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Privacy
  {
    '80tlcz49': {
      'en': 'Privacy Policy',
      'he': '',
      'ru': '',
    },
    'gvtteas8': {
      'en': 'Privacy Policy for SheBeauty\nEffective Date:  06.08.2025',
      'he': '',
      'ru': '',
    },
    'ek3r56vq': {
      'en': '\n\n1. Introduction',
      'he': '',
      'ru': '',
    },
    'swuxr9ex': {
      'en':
          '\n\nWelcome to SheBeauty. Your privacy is important to us, and we are committed to protecting your personal data. This Privacy Policy explains how we collect, use, disclose, and safeguard your information when you use our mobile app.',
      'he': '',
      'ru': '',
    },
    '78w5d5o7': {
      'en': '\n\n2. Information We Collect',
      'he': '',
      'ru': '',
    },
    '36mp0vsc': {
      'en':
          '\n\nWe may collect the following types of information:\n\nPersonal Information: Name, phone number, email address, profile photo, location.\n\nBooking Information: Services booked, appointment times, payment status.\n\nDevice Information: Device type, operating system, IP address, app usage data.\n\nMessages: Conversations between users and salons for appointment details.',
      'he': '',
      'ru': '',
    },
    'zgwvot61': {
      'en': '\n\n3. How We Use Your Information',
      'he': '',
      'ru': '',
    },
    'd20ws9pc': {
      'en':
          '\n\nWe use your information to:\n\nProvide and manage appointments and bookings.\n\nConnect you with beauty salons and professionals.\n\nSend notifications (e.g., appointment reminders, offers).\n\nImprove app functionality and user experience.\n\nEnsure account security and prevent fraud.\n\n',
      'he': '',
      'ru': '',
    },
    '7l8s7bm0': {
      'en': '\n\n4. Your Choices',
      'he': '',
      'ru': '',
    },
    '1tl5ealb': {
      'en':
          '\n\nYou can access or update your personal information in your profile.\n\nYou may opt out of push notifications in your phone settings.\n\nYou can delete your account at any time by contacting support.',
      'he': '',
      'ru': '',
    },
    'ttxbat65': {
      'en': '\n\n5. Data Security',
      'he': '',
      'ru': '',
    },
    'gvqdjbgj': {
      'en':
          '\n\nWe implement industry-standard security measures to protect your information. However, no system is 100% secure.',
      'he': '',
      'ru': '',
    },
    'ioteqpyo': {
      'en': '\n\n6. Contact Us',
      'he': '',
      'ru': '',
    },
    'xvtapuhn': {
      'en':
          '\n\nIf you have questions or concerns, contact us at:\n📧 support@shebeauty.app',
      'he': '',
      'ru': '',
    },
    'twocz652': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // TermsCondition
  {
    '83u3gtjd': {
      'en': 'Terms & Conditions',
      'he': '',
      'ru': '',
    },
    'e7h258tj': {
      'en': 'Terms and Conditions for SheBeauty\nEffective Date: 06.08.2025',
      'he': '',
      'ru': '',
    },
    'v3wohxp3': {
      'en': '\n\n1. Introduction',
      'he': '',
      'ru': '',
    },
    'yvmw0hc6': {
      'en':
          '\n\nWelcome to SheBeauty, the mobile application (“App”) operated by [Your Company Name] (“we”, “us”, “our”). These Terms and Conditions govern your use of SheBeauty as a Client (user booking services) or Worker (salon or independent beauty professional).\n\nBy downloading, accessing, or using the app, you agree to these Terms. If you do not agree, do not use the app.',
      'he': '',
      'ru': '',
    },
    '0xmin757': {
      'en': '\n\n2. Account Registration',
      'he': '',
      'ru': '',
    },
    'sqvyqmcz': {
      'en':
          '\n\nYou must be at least 18 years old to use SheBeauty.\n\nYou agree to provide accurate, current, and complete information during sign-up.\n\nYou are responsible for maintaining the confidentiality of your account and password.',
      'he': '',
      'ru': '',
    },
    'tly7hhrd': {
      'en': '\n\n3. User Roles',
      'he': '',
      'ru': '',
    },
    'mrc4im7d': {
      'en':
          '\n\nClient: You can browse salons, book services, chat with salons, and leave reviews.\n\nWorker (Seller): You may offer beauty services, manage appointments, and communicate with clients.',
      'he': '',
      'ru': '',
    },
    'h71fb1wc': {
      'en': '\n\n4. Bookings & Payments',
      'he': '',
      'ru': '',
    },
    'cirw3c0w': {
      'en':
          '\n\nAll bookings made through SheBeauty are subject to availability.\n\nSome salons may require upfront or full payment.\n\nCancellation and refund policies are determined by the salon or worker and must be clearly communicated.',
      'he': '',
      'ru': '',
    },
    '1jorme15': {
      'en': '\n\n5. Conduct Guidelines',
      'he': '',
      'ru': '',
    },
    '3wvg8fkz': {
      'en':
          '\n\nYou agree not to:\n\nUse false information or impersonate another person.\n\nPost harmful, offensive, or abusive content.\n\nViolate any laws or third-party rights.\n\nWe reserve the right to suspend or terminate accounts for violating these rules.',
      'he': '',
      'ru': '',
    },
    '3xgbeknf': {
      'en': '\n\n6. Reviews and Ratings',
      'he': '',
      'ru': '',
    },
    'ckzu2vcy': {
      'en':
          '\n\nClients may leave reviews and ratings after appointments. Reviews must be honest and respectful. We may remove reviews that violate our policies.',
      'he': '',
      'ru': '',
    },
    't3lbrxx7': {
      'en': '\n\nContact Us',
      'he': '',
      'ru': '',
    },
    'xzutikgq': {
      'en': '\n\nFor questions or support:\n📧 support@shebeauty.app',
      'he': '',
      'ru': '',
    },
    'hw861wt2': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // About
  {
    'q6hc2fl4': {
      'en': 'About',
      'he': '',
      'ru': '',
    },
    '92zpsmsa': {
      'en': 'Stylee',
      'he': '',
      'ru': '',
    },
    '292uctpr': {
      'en': '1.0.0',
      'he': '',
      'ru': '',
    },
    '7htqaidc': {
      'en':
          'Stylee is your personal gateway to expert beauty care — built exclusively for women. Whether you’re looking to book a haircut, manicure, facial, or any beauty treatment, SheBeauty connects you instantly with trusted salons and independent beauty professionals near you.',
      'he': '',
      'ru': '',
    },
    'mrh7v6j7': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // JoinAsSalon
  {
    'mcmks8a3': {
      'en': 'Salon details',
      'he': '',
      'ru': '',
    },
    '4q5y0q1r': {
      'en': 'Tell us about your salon',
      'he': '',
      'ru': '',
    },
    'm9fzgzxh': {
      'en':
          'Start by providing your salon’s name and the type of beauty services you offer.',
      'he': '',
      'ru': '',
    },
    'm2srfl1c': {
      'en': 'Salon name',
      'he': '',
      'ru': '',
    },
    '5f8mzywf': {
      'en': 'Enter salon\'s name',
      'he': '',
      'ru': '',
    },
    'p8l9znvr': {
      'en': 'Salon Type',
      'he': '',
      'ru': '',
    },
    'eex28wdy': {
      'en': 'About salon',
      'he': '',
      'ru': '',
    },
    'qnre5hhd': {
      'en': 'Short description',
      'he': '',
      'ru': '',
    },
    'l2v2u979': {
      'en': 'Add location & showcase your space',
      'he': '',
      'ru': '',
    },
    '3pcds96p': {
      'en':
          'Help clients find you and see your beautiful space with a few photos.',
      'he': '',
      'ru': '',
    },
    'md12xn66': {
      'en': 'City & Street Address',
      'he': '',
      'ru': '',
    },
    'q4ivv8lf': {
      'en': 'New york street 22...',
      'he': '',
      'ru': '',
    },
    'dfuij0ht': {
      'en': 'Add photos',
      'he': '',
      'ru': '',
    },
    'jdw2vzwn': {
      'en': 'Set your availability',
      'he': '',
      'ru': '',
    },
    'cgajdz12': {
      'en': ' Let clients know when you’re open by setting weekly hours.',
      'he': '',
      'ru': '',
    },
    '46mdar95': {
      'en': 'Closed',
      'he': '',
      'ru': '',
    },
    'ooqgqjlc': {
      'en': 'From',
      'he': '',
      'ru': '',
    },
    '1z8atu3h': {
      'en': 'To',
      'he': '',
      'ru': '',
    },
    'u7q8nd07': {
      'en': 'What do you offer?',
      'he': '',
      'ru': '',
    },
    'knu8d1z8': {
      'en':
          'List all the services your salon offers — from haircuts to facials. Include pricing and duration to make it easier for clients to book.',
      'he': '',
      'ru': '',
    },
    'pu05r0p6': {
      'en': 'Add your services',
      'he': '',
      'ru': '',
    },
    'w74012fd': {
      'en': 'Add new',
      'he': '',
      'ru': '',
    },
    '3b4sfl3e': {
      'en': 'Add Your Team',
      'he': '',
      'ru': '',
    },
    'pfecnnq0': {
      'en':
          'Showcase the professionals who deliver your services. Clients trust salons with clear, professional teams.',
      'he': '',
      'ru': '',
    },
    'wf4qdhpm': {
      'en': 'Add more members',
      'he': '',
      'ru': '',
    },
    'kpd7472f': {
      'en': 'Next',
      'he': '',
      'ru': '',
    },
    'nve2xppr': {
      'en': 'Back',
      'he': '',
      'ru': '',
    },
    'd10jyshk': {
      'en': 'Next',
      'he': '',
      'ru': '',
    },
    'hfnq1arp': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // SelectServices
  {
    'okdp9f2r': {
      'en': 'Select services',
      'he': '',
      'ru': '',
    },
    '0ff8ln5v': {
      'en': 'Continue',
      'he': '',
      'ru': '',
    },
    '922mponb': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // FirstTimeOrNot
  {
    'xnebfuxa': {
      'en': 'Yes',
      'he': '',
      'ru': '',
    },
    '324amhqb': {
      'en': 'This is my first visit',
      'he': '',
      'ru': '',
    },
    'ygjuxpas': {
      'en': 'No',
      'he': '',
      'ru': '',
    },
    'cc7abyvp': {
      'en': 'I have visited before ',
      'he': '',
      'ru': '',
    },
    '118h9hd1': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // ReviewConfirm
  {
    '0upn1311': {
      'en': 'Review and confirm',
      'he': '',
      'ru': '',
    },
    '8rba9t9l': {
      'en': 'Confirm',
      'he': '',
      'ru': '',
    },
    'b6b7ay9o': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // SuccessConfirmed
  {
    'hmq6wr9c': {
      'en': 'Booking Confirmed',
      'he': '',
      'ru': '',
    },
    'nkayewam': {
      'en': 'Your appointment has been successfully booked. See you soon!',
      'he': '',
      'ru': '',
    },
    'upr1qphn': {
      'en': 'See all details',
      'he': '',
      'ru': '',
    },
    'g984xoyv': {
      'en': 'Back to home',
      'he': '',
      'ru': '',
    },
    'w059otyt': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // ReasonToDelete
  {
    'x8r43mq4': {
      'en': 'Cancel booking',
      'he': '',
      'ru': '',
    },
    'gw7tvsu1': {
      'en': 'Reason for cancellation of the booking',
      'he': '',
      'ru': '',
    },
    '5d0dmvbw': {
      'en':
          'I confirm that i have reviewed and agree to the cancel schedule. I understand that changes to the booking may affect availability and fees, and i accept any associated terms and conditions.',
      'he': '',
      'ru': '',
    },
    'b9v8d2d7': {
      'en': 'Submit',
      'he': '',
      'ru': '',
    },
    'nd8yub8i': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // SalonCreated
  {
    'egvwuuto': {
      'en': 'Your salon is now live!',
      'he': '',
      'ru': '',
    },
    'qb787ybg': {
      'en': 'Clients can now discover your services and book appointments.',
      'he': '',
      'ru': '',
    },
    '548g0nzg': {
      'en': 'View my salon',
      'he': '',
      'ru': '',
    },
    '1tjdsrtp': {
      'en': 'Go to dashboard',
      'he': '',
      'ru': '',
    },
    'z511ig9y': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // HostHomePage
  {
    'mlx81utn': {
      'en': 'Page Title',
      'he': '',
      'ru': '',
    },
    '214njr9v': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // HostChat
  {
    'vt4o1rsu': {
      'en': 'Messages',
      'he': '',
      'ru': '',
    },
    'frs1ww95': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // HostProfile
  {
    'ixk7j5ez': {
      'en': 'Bookings',
      'he': '',
      'ru': '',
    },
    'ko11djj8': {
      'en': 'Clients',
      'he': '',
      'ru': '',
    },
    '6svuqaxz': {
      'en': 'Earnings',
      'he': '',
      'ru': '',
    },
    'w9425n1i': {
      'en': 'My team',
      'he': '',
      'ru': '',
    },
    '75x5132s': {
      'en': 'My services',
      'he': '',
      'ru': '',
    },
    '9ks5658e': {
      'en': 'Account settings',
      'he': '',
      'ru': '',
    },
    'ao0gs0ci': {
      'en': 'Security',
      'he': '',
      'ru': '',
    },
    '9fitg8xi': {
      'en': 'Language',
      'he': '',
      'ru': '',
    },
    'q0pxgtzl': {
      'en': 'Appearance',
      'he': '',
      'ru': '',
    },
    'qy4s55zi': {
      'en': 'Help center',
      'he': '',
      'ru': '',
    },
    'degjtfrj': {
      'en': 'About App',
      'he': '',
      'ru': '',
    },
    '98lnn0ht': {
      'en': 'Logout',
      'he': '',
      'ru': '',
    },
    '927j5v79': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // SingleMessage
  {
    '6mdm3pbt': {
      'en': 'Page Title',
      'he': '',
      'ru': '',
    },
    '33aplkb2': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // SearchArchive
  {
    'szzwap5n': {
      'en': 'New york, street 21...',
      'he': '',
      'ru': '',
    },
    'rithidw4': {
      'en': 'Price',
      'he': '',
      'ru': '',
    },
    'bfjngoxy': {
      'en': 'Type',
      'he': '',
      'ru': '',
    },
    'c9zq06xz': {
      'en': 'Rating',
      'he': '',
      'ru': '',
    },
    'quwc099c': {
      'en': 'Location',
      'he': '',
      'ru': '',
    },
    'dt2zp3kj': {
      'en': 'Sort by',
      'he': '',
      'ru': '',
    },
    'c1lawho0': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // HostServices
  {
    'o3rdrvnn': {
      'en': 'My services',
      'he': '',
      'ru': '',
    },
    'ssqgb0mr': {
      'en': 'Add new',
      'he': '',
      'ru': '',
    },
    'zmr7rwmw': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // HostMyTeam
  {
    'v22uykdj': {
      'en': 'My Team',
      'he': '',
      'ru': '',
    },
    'wf6419jb': {
      'en': 'Add new',
      'he': '',
      'ru': '',
    },
    'volyz10h': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Paymentmethods
  {
    '88tfxlo4': {
      'en': 'Payment',
      'he': '',
      'ru': '',
    },
    'dklnwtij': {
      'en': 'Connected',
      'he': '',
      'ru': '',
    },
    'mz487in8': {
      'en': 'Add new card',
      'he': '',
      'ru': '',
    },
    'g0136gmt': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // AddNewCard
  {
    '2lvrc1y6': {
      'en': 'Add new card',
      'he': '',
      'ru': '',
    },
    'wn0250je': {
      'en': 'Add',
      'he': '',
      'ru': '',
    },
    'jkyvfw0o': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // SelectPaymentMethods
  {
    'jt9e9deo': {
      'en': 'Payment',
      'he': '',
      'ru': '',
    },
    'ds4cqa4l': {
      'en': 'Save',
      'he': '',
      'ru': '',
    },
    '5x7pj8gd': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // HostNotification
  {
    'cpmco7fq': {
      'en': 'Notifications',
      'he': '',
      'ru': '',
    },
    'qfvbhfb9': {
      'en': 'New Booking Received',
      'he': '',
      'ru': '',
    },
    'rew251mf': {
      'en': '1 June  |  09:00 AM',
      'he': '',
      'ru': '',
    },
    'xlhsdad6': {
      'en': 'You have a new booking request. Check your schedule!\"',
      'he': '',
      'ru': '',
    },
    'cn5j72z2': {
      'en': 'Booking Canceled',
      'he': '',
      'ru': '',
    },
    '0hlmr5hc': {
      'en': 'Today  |  11:25 AM',
      'he': '',
      'ru': '',
    },
    'qi2dav3n': {
      'en': 'A client has canceled their booking.\"',
      'he': '',
      'ru': '',
    },
    'uff19c69': {
      'en': 'New Message from Client',
      'he': '',
      'ru': '',
    },
    'jdt7jgj9': {
      'en': '28 March  |  15:48 PM',
      'he': '',
      'ru': '',
    },
    'qgzs462b': {
      'en': 'You have a new message from a client.\"',
      'he': '',
      'ru': '',
    },
    '47ezhftz': {
      'en': 'Payout Processed',
      'he': '',
      'ru': '',
    },
    'kcudlxlg': {
      'en': '2 March  |  14:41 PM',
      'he': '',
      'ru': '',
    },
    'liw6jrf9': {
      'en': 'Your recent payout has been successfully processed.',
      'he': '',
      'ru': '',
    },
    'avryrsf5': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Allreviews
  {
    'f98o7iip': {
      'en': 'All reviews',
      'he': '',
      'ru': '',
    },
    '887dc0qw': {
      'en': '/5',
      'he': '',
      'ru': '',
    },
    'brs2ge4s': {
      'en': '5',
      'he': '',
      'ru': '',
    },
    'b7fu6878': {
      'en': '4',
      'he': '',
      'ru': '',
    },
    'r2h8m4lb': {
      'en': '3',
      'he': '',
      'ru': '',
    },
    'dal90r0j': {
      'en': '2',
      'he': '',
      'ru': '',
    },
    '1o84fwwb': {
      'en': '1',
      'he': '',
      'ru': '',
    },
    'iu41pba9': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // SearchSalons
  {
    'jk2spbdy': {
      'en': 'New york, street 211...',
      'he': '',
      'ru': '',
    },
    'm80l0du0': {
      'en': 'Sort by',
      'he': '',
      'ru': '',
    },
    '0o4sa4t5': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Login2
  {
    'g3wjl27e': {
      'en': 'Welcome Back!',
      'he': '',
      'ru': '',
    },
    'ik06yikz': {
      'en': 'Login to continue',
      'he': '',
      'ru': '',
    },
    'tlwvdt04': {
      'en': 'Email',
      'he': '',
      'ru': '',
    },
    'h2990b5i': {
      'en': 'TextField',
      'he': '',
      'ru': '',
    },
    '0e6aa31t': {
      'en': 'example@domain.com',
      'he': '',
      'ru': '',
    },
    'jhk63iwe': {
      'en': 'Password',
      'he': '',
      'ru': '',
    },
    'fmrb8lc8': {
      'en': '12345678',
      'he': '',
      'ru': '',
    },
    '5mzlb3tv': {
      'en': 'Login',
      'he': '',
      'ru': '',
    },
    '86qlddtu': {
      'en': 'Don\'t have an account?',
      'he': '',
      'ru': '',
    },
    '9injcgpl': {
      'en': 'Sign up',
      'he': '',
      'ru': '',
    },
    '6v10h04i': {
      'en': 'or',
      'he': '',
      'ru': '',
    },
    '819pff64': {
      'en': 'Sign in with Apple',
      'he': '',
      'ru': '',
    },
    'yhia4yxk': {
      'en': 'Continue with Google',
      'he': '',
      'ru': '',
    },
    'v9zklp96': {
      'en': 'Continue with Facebook',
      'he': '',
      'ru': '',
    },
    'gtdazubn': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
  },
  // Loading
  {
    'lcenvqod': {
      'en': 'Signing in...',
      'he': '',
      'ru': '',
    },
  },
  // Navbar
  {
    'j0lz3ula': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
    '1meig25w': {
      'en': 'Booking',
      'he': '',
      'ru': '',
    },
    'ney107ts': {
      'en': 'Saved',
      'he': '',
      'ru': '',
    },
    'whnemmev': {
      'en': 'Message',
      'he': '',
      'ru': '',
    },
    'dunmlybb': {
      'en': 'Profile',
      'he': '',
      'ru': '',
    },
  },
  // SalonsCard
  {
    'm756gwjj': {
      'en': 'No ratings yet',
      'he': '',
      'ru': '',
    },
  },
  // EmptyFavorites
  {
    '4z0h65b7': {
      'en': 'No favorites',
      'he': '',
      'ru': '',
    },
    'wfcjsk3z': {
      'en': 'Your favorites list is empty. Let\'s fill it up!',
      'he': '',
      'ru': '',
    },
    'b7zxuag9': {
      'en': 'Start searching',
      'he': '',
      'ru': '',
    },
  },
  // UploadImage
  {
    'ifu1qeg7': {
      'en': 'Take a picture',
      'he': '',
      'ru': '',
    },
    'opq5s5z3': {
      'en': 'Upload from library',
      'he': '',
      'ru': '',
    },
    'mc2juqzb': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
  },
  // Terminate
  {
    'fjukwkl0': {
      'en': 'Terminate all other sessions',
      'he': '',
      'ru': '',
    },
    'nqda2kmh': {
      'en': 'Are you sure you want to terminate all other sessions?',
      'he': '',
      'ru': '',
    },
    '4n4xqxgp': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    'n5dwbo4r': {
      'en': 'Terminate',
      'he': '',
      'ru': '',
    },
  },
  // DeleteAccount
  {
    'abtfwcxn': {
      'en': 'Delete account',
      'he': '',
      'ru': '',
    },
    'k28wlnqm': {
      'en': 'This action is permanent and cannot be undone.',
      'he': '',
      'ru': '',
    },
    'offuejgd': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    '4ol9p7ls': {
      'en': 'Delete',
      'he': '',
      'ru': '',
    },
  },
  // Logout
  {
    'jp9vkgp2': {
      'en': 'Logout',
      'he': '',
      'ru': '',
    },
    'ouspiimk': {
      'en': 'Are you sure you want to log out ?',
      'he': '',
      'ru': '',
    },
    '6xpd6gzu': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    'c9qklqv1': {
      'en': 'Logout',
      'he': '',
      'ru': '',
    },
  },
  // CitySelect
  {
    'v3ltmvvd': {
      'en': 'Location',
      'he': '',
      'ru': '',
    },
    '03c19sgl': {
      'en': 'City, zip code, region or country',
      'he': '',
      'ru': '',
    },
  },
  // SalonTypeSelect
  {
    'o3t8nnxs': {
      'en': 'Select salon type',
      'he': '',
      'ru': '',
    },
  },
  // WorkHoursFrom
  {
    '5pp4z3tv': {
      'en': 'Opening hours',
      'he': '',
      'ru': '',
    },
  },
  // WorkHoursTill
  {
    '09fr92nc': {
      'en': 'Closing hours',
      'he': '',
      'ru': '',
    },
  },
  // ConfirmLoading
  {
    'ggfmkhmo': {
      'en': 'Confirming...',
      'he': '',
      'ru': '',
    },
  },
  // AddServices
  {
    'cqwnd9ys': {
      'en': 'Add new service',
      'he': '',
      'ru': '',
    },
    '7wpja8ja': {
      'en': 'Service name',
      'he': '',
      'ru': '',
    },
    's2cfqlk3': {
      'en': 'Service price',
      'he': '',
      'ru': '',
    },
    't5ej77nw': {
      'en': 'Select duration',
      'he': '',
      'ru': '',
    },
    '882hfv6q': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    '7pvtprbb': {
      'en': 'Save',
      'he': '',
      'ru': '',
    },
  },
  // SelectDurations
  {
    '7dr7mqua': {
      'en': 'Select Durations',
      'he': '',
      'ru': '',
    },
    'yxqw6r57': {
      'en': 'Save',
      'he': '',
      'ru': '',
    },
  },
  // SelectCategory
  {
    'jflubdn2': {
      'en': 'Select service category',
      'he': '',
      'ru': '',
    },
    'tzhz4eg0': {
      'en': 'Search service category',
      'he': '',
      'ru': '',
    },
    'gdqeosws': {
      'en': 'Save',
      'he': '',
      'ru': '',
    },
  },
  // DeleteService
  {
    'hw2325hd': {
      'en': 'Are you sure you want to delete this service?',
      'he': '',
      'ru': '',
    },
    'j2wn4e5l': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    'v8cdaa1o': {
      'en': 'Yes, delete',
      'he': '',
      'ru': '',
    },
  },
  // EditService
  {
    'tyns5mxi': {
      'en': 'Edit service',
      'he': '',
      'ru': '',
    },
    '9c1ejuh6': {
      'en': 'Service name',
      'he': '',
      'ru': '',
    },
    'j350ysvk': {
      'en': 'Service price',
      'he': '',
      'ru': '',
    },
    'hvk1eqfv': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    'y5oxrhwo': {
      'en': 'Save',
      'he': '',
      'ru': '',
    },
  },
  // SelectPositions
  {
    'yejrafpp': {
      'en': 'Select Position',
      'he': '',
      'ru': '',
    },
  },
  // AddedTeamCard
  {
    'a7jo3hvq': {
      'en': 'Delete',
      'he': '',
      'ru': '',
    },
  },
  // DeleteTeamMember
  {
    'pxt9br8b': {
      'en': 'Are you sure you want to delete this team member?',
      'he': '',
      'ru': '',
    },
    '4rmrzj4o': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    '46j42d0c': {
      'en': 'Yes, delete',
      'he': '',
      'ru': '',
    },
  },
  // Uploading
  {
    'afhyx6d1': {
      'en': 'Uploading image...',
      'he': '',
      'ru': '',
    },
  },
  // Publish
  {
    '18lrdkcy': {
      'en': 'Publish',
      'he': '',
      'ru': '',
    },
    'rbf2tqwa': {
      'en': 'Are you sure you want to publish this salon?',
      'he': '',
      'ru': '',
    },
    'cql92tf0': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    'eckmg7xy': {
      'en': 'Publish',
      'he': '',
      'ru': '',
    },
  },
  // PublishingLoading
  {
    'j6e9qpd3': {
      'en': 'Publishing...',
      'he': '',
      'ru': '',
    },
  },
  // HostNavbar
  {
    'tj1579me': {
      'en': 'Home',
      'he': '',
      'ru': '',
    },
    '8dbbfvg4': {
      'en': 'Bookings',
      'he': '',
      'ru': '',
    },
    '0i466cbg': {
      'en': 'Chats',
      'he': '',
      'ru': '',
    },
    'nc7leope': {
      'en': 'Profile',
      'he': '',
      'ru': '',
    },
  },
  // FilterTypes
  {
    'gqmr8gt2': {
      'en': 'Salon type',
      'he': '',
      'ru': '',
    },
    '4431o086': {
      'en': 'Apply',
      'he': '',
      'ru': '',
    },
  },
  // FilterPrice
  {
    'h2isgbz7': {
      'en': 'Price',
      'he': '',
      'ru': '',
    },
    'qgz1pcow': {
      'en': 'Maximum price',
      'he': '',
      'ru': '',
    },
    'aoy4595r': {
      'en': 'Clear filter',
      'he': '',
      'ru': '',
    },
    'aeolk8qe': {
      'en': 'Apply',
      'he': '',
      'ru': '',
    },
  },
  // NoSalonFound
  {
    'eb764f8p': {
      'en': 'No salon found',
      'he': '',
      'ru': '',
    },
    'aqfzwuk3': {
      'en': 'Try adjusting your search or filter to find a salon',
      'he': '',
      'ru': '',
    },
  },
  // FilterRatings
  {
    'azavzj75': {
      'en': 'Ratings',
      'he': '',
      'ru': '',
    },
    '0ls75ra9': {
      'en': 'Apply',
      'he': '',
      'ru': '',
    },
  },
  // EmptyChat
  {
    '1yb23rb0': {
      'en': 'No chats yet',
      'he': '',
      'ru': '',
    },
    'g0bvloxq': {
      'en': 'Book an appointment to start chatting \nwith the salon',
      'he': '',
      'ru': '',
    },
    's8pbw770': {
      'en': 'Go to bookings',
      'he': '',
      'ru': '',
    },
  },
  // EmptyChatHost
  {
    'bo4x6k7c': {
      'en': 'No chats yet',
      'he': '',
      'ru': '',
    },
    'fk5tyyyp': {
      'en': 'Once clients message you, their chats will \nappear here.',
      'he': '',
      'ru': '',
    },
  },
  // HostEmptyBookingStatus
  {
    'jhga8o7q': {
      'en': 'No bookings found.',
      'he': '',
      'ru': '',
    },
    '7y0k6yfq': {
      'en': 'Bookings in this status will show up \nhere once available.',
      'he': '',
      'ru': '',
    },
  },
  // EditChat
  {
    'jyze0jrv': {
      'en': 'Clear chat',
      'he': '',
      'ru': '',
    },
    'jzzr3hby': {
      'en': 'Export chat history',
      'he': '',
      'ru': '',
    },
    'dmcl0tq8': {
      'en': 'Delete chat',
      'he': '',
      'ru': '',
    },
    'wiad1vrq': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
  },
  // DeleteChat
  {
    'de5tofap': {
      'en': 'Are you sure you want to delete the chat?',
      'he': '',
      'ru': '',
    },
    '3wbuhgth': {
      'en': 'This action cannot be undone.',
      'he': '',
      'ru': '',
    },
    'ulkxntid': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    'jz0cpkb5': {
      'en': 'Delete',
      'he': '',
      'ru': '',
    },
  },
  // ClearHistoryChat
  {
    '70lvb238': {
      'en': 'Clear all messages in this chat?',
      'he': '',
      'ru': '',
    },
    'p56rm9tb': {
      'en': 'This will remove all conversation history.',
      'he': '',
      'ru': '',
    },
    'yajdgidt': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    'of812okd': {
      'en': 'Clear',
      'he': '',
      'ru': '',
    },
  },
  // EmptyMessages
  {
    'fl293okr': {
      'en': 'No messages here yet...',
      'he': '',
      'ru': '',
    },
    'yyavkxco': {
      'en': 'Send a message to begin chatting.',
      'he': '',
      'ru': '',
    },
  },
  // HostEditService
  {
    '7kp88u7m': {
      'en': 'Edit service',
      'he': '',
      'ru': '',
    },
    'x6o6qlix': {
      'en': 'Service name',
      'he': '',
      'ru': '',
    },
    'felu6xd1': {
      'en': 'Service price',
      'he': '',
      'ru': '',
    },
    '5tzvyrg5': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    '1jlyr71z': {
      'en': 'Save',
      'he': '',
      'ru': '',
    },
  },
  // HostDeleteService
  {
    'p7hoq7pb': {
      'en': 'Are you sure you want to delete this service?',
      'he': '',
      'ru': '',
    },
    'tc56b1v6': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    '7nuc4tff': {
      'en': 'Yes, delete',
      'he': '',
      'ru': '',
    },
  },
  // HostTeamCard
  {
    'klcab90g': {
      'en': 'Delete',
      'he': '',
      'ru': '',
    },
  },
  // HostDeleteTeam
  {
    'v5nodtks': {
      'en': 'Are you sure you want to delete this team member?',
      'he': '',
      'ru': '',
    },
    '4jmcatdf': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    'riynwax9': {
      'en': 'Yes, delete',
      'he': '',
      'ru': '',
    },
  },
  // HostAddTeam
  {
    'zypo6s99': {
      'en': 'Add new member',
      'he': '',
      'ru': '',
    },
    'tajdgqb0': {
      'en': 'Name',
      'he': '',
      'ru': '',
    },
    '5t6hgt8q': {
      'en': 'Name',
      'he': '',
      'ru': '',
    },
    'itfw2b99': {
      'en': 'Save',
      'he': '',
      'ru': '',
    },
  },
  // HostAddService
  {
    'e3if6nhp': {
      'en': 'Add new service',
      'he': '',
      'ru': '',
    },
    'onzguxks': {
      'en': 'Service name',
      'he': '',
      'ru': '',
    },
    '9ssvnxfw': {
      'en': 'Service price',
      'he': '',
      'ru': '',
    },
    'yxmaflwm': {
      'en': 'Select duration',
      'he': '',
      'ru': '',
    },
    'je0kw0ml': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    'cq1sfqtp': {
      'en': 'Save',
      'he': '',
      'ru': '',
    },
  },
  // Review
  {
    'ym0ec19s': {
      'en': 'How would you rate ',
      'he': '',
      'ru': '',
    },
    'nz2cd1xx': {
      'en': 'Kimchi bar sssdfsdfsldf',
      'he': '',
      'ru': '',
    },
    '7pxk2vga': {
      'en':
          'Your opinion matters. Share your thoughts about your recent service.',
      'he': '',
      'ru': '',
    },
    'a6vi85sl': {
      'en':
          'By submitting your review, you consent to disclose your name and that you are a customer of SheBeauty.',
      'he': '',
      'ru': '',
    },
    'kp9ebqdl': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    'bdddqkrh': {
      'en': 'Leave a review',
      'he': '',
      'ru': '',
    },
  },
  // EditReview
  {
    'tn2e55r6': {
      'en': 'How would you rate ',
      'he': '',
      'ru': '',
    },
    'f11tx4m0': {
      'en':
          'Your opinion matters. Share your thoughts about your recent service.',
      'he': '',
      'ru': '',
    },
    'gy96inva': {
      'en':
          'By submitting your review, you consent to disclose your name and that you are a customer of SheBeauty.',
      'he': '',
      'ru': '',
    },
    'lutwkjte': {
      'en': 'Cancel',
      'he': '',
      'ru': '',
    },
    'yoz3x7nc': {
      'en': 'Save',
      'he': '',
      'ru': '',
    },
  },
  // EmptyUpcome
  {
    'vk9agdu6': {
      'en': 'No bookings yet.',
      'he': '',
      'ru': '',
    },
    'pozhy4ts': {
      'en': 'You haven’t received any bookings yet. \nStay tuned!',
      'he': '',
      'ru': '',
    },
  },
  // FilterLocations
  {
    'm02qna5k': {
      'en': 'Locations',
      'he': '',
      'ru': '',
    },
    'yc3ycclm': {
      'en': 'Apply',
      'he': '',
      'ru': '',
    },
  },
  // Miscellaneous
  {
    '5boip34c': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'q0hh1580': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'osudh6u3': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'xvcklo4r': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'itl4i2it': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'vum8dmmu': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'q3a9js5t': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'u0a4lrks': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'mrgfymoo': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'ugg1pm5i': {
      'en': '',
      'he': '',
      'ru': '',
    },
    '9qmw9x1p': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'edx9brd8': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'ywe3hx24': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'yw1hi7co': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'gvcdnp02': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'npwcbpqk': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'nwky6eoe': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'exli0usj': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'eadvtg64': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'qf5l36tn': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'cob1nx8d': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'eokkfll8': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'hxet49g0': {
      'en': '',
      'he': '',
      'ru': '',
    },
    '951sc28o': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'cev3vdol': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'hr76l2g6': {
      'en': '',
      'he': '',
      'ru': '',
    },
    'cgo7m1fi': {
      'en': '',
      'he': '',
      'ru': '',
    },
  },
].reduce((a, b) => a..addAll(b));
