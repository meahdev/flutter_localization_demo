// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Localization Demo';

  @override
  String get headline => 'Build multilingual Flutter apps';

  @override
  String get subtitle =>
      'ARB files keep UI text organized, generated strings keep code safe, and context extensions keep widgets clean.';

  @override
  String get selectedLanguage => 'Selected language';

  @override
  String welcomeUser(String name) {
    return 'Welcome, $name!';
  }

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks',
      one: '1 task',
      zero: 'No tasks',
    );
    return '$_temp0';
  }

  @override
  String get emptyStateTitle => 'No reports yet';

  @override
  String get emptyStateMessage =>
      'When new reports arrive, they will appear here.';

  @override
  String get primaryAction => 'Create report';
}
