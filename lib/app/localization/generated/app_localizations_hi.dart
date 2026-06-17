// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appTitle => 'लोकलाइजेशन डेमो';

  @override
  String get headline => 'बहुभाषी Flutter ऐप बनाएं';

  @override
  String get subtitle =>
      'ARB फाइलें UI टेक्स्ट को व्यवस्थित रखती हैं, जनरेटेड स्ट्रिंग्स कोड को सुरक्षित बनाती हैं और context extensions widgets को साफ रखती हैं।';

  @override
  String get selectedLanguage => 'चुनी गई भाषा';

  @override
  String welcomeUser(String name) {
    return 'स्वागत है, $name!';
  }

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count कार्य',
      one: '1 कार्य',
      zero: 'कोई कार्य नहीं',
    );
    return '$_temp0';
  }

  @override
  String get emptyStateTitle => 'अभी कोई रिपोर्ट नहीं';

  @override
  String get emptyStateMessage => 'नई रिपोर्ट आने पर वे यहां दिखाई देंगी।';

  @override
  String get primaryAction => 'रिपोर्ट बनाएं';
}
