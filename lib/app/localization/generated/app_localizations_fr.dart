// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Démo de localisation';

  @override
  String get headline => 'Créez des apps Flutter multilingues';

  @override
  String get subtitle =>
      'Les fichiers ARB organisent le texte, les chaînes générées sécurisent le code et les extensions de contexte gardent les widgets propres.';

  @override
  String get selectedLanguage => 'Langue sélectionnée';

  @override
  String welcomeUser(String name) {
    return 'Bienvenue, $name !';
  }

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches',
      one: '1 tâche',
      zero: 'Aucune tâche',
    );
    return '$_temp0';
  }

  @override
  String get emptyStateTitle => 'Aucun rapport pour le moment';

  @override
  String get emptyStateMessage =>
      'Lorsque de nouveaux rapports arriveront, ils apparaîtront ici.';

  @override
  String get primaryAction => 'Créer un rapport';
}
