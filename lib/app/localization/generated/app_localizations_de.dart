// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'Lokalisierungsdemo';

  @override
  String get headline => 'Mehrsprachige Flutter-Apps bauen';

  @override
  String get subtitle =>
      'ARB-Dateien organisieren UI-Texte, generierte Strings machen Code sicher und Context-Erweiterungen halten Widgets sauber.';

  @override
  String get selectedLanguage => 'Ausgewählte Sprache';

  @override
  String welcomeUser(String name) {
    return 'Willkommen, $name!';
  }

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Aufgaben',
      one: '1 Aufgabe',
      zero: 'Keine Aufgaben',
    );
    return '$_temp0';
  }

  @override
  String get emptyStateTitle => 'Noch keine Berichte';

  @override
  String get emptyStateMessage =>
      'Wenn neue Berichte eintreffen, erscheinen sie hier.';

  @override
  String get primaryAction => 'Bericht erstellen';
}
