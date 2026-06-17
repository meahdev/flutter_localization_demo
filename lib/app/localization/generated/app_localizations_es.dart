// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Demo de localización';

  @override
  String get headline => 'Crea apps Flutter multilingües';

  @override
  String get subtitle =>
      'Los archivos ARB organizan el texto, las cadenas generadas hacen el código seguro y las extensiones de contexto mantienen los widgets limpios.';

  @override
  String get selectedLanguage => 'Idioma seleccionado';

  @override
  String welcomeUser(String name) {
    return 'Bienvenida, $name!';
  }

  @override
  String itemCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tareas',
      one: '1 tarea',
      zero: 'Sin tareas',
    );
    return '$_temp0';
  }

  @override
  String get emptyStateTitle => 'Aún no hay informes';

  @override
  String get emptyStateMessage =>
      'Cuando lleguen nuevos informes, aparecerán aquí.';

  @override
  String get primaryAction => 'Crear informe';
}
