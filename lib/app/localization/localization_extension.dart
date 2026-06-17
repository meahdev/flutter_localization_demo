import 'package:flutter/widgets.dart';

import 'generated/app_localizations.dart';

/// Provides short access to generated localization strings.
extension LocalizationExtension on BuildContext {
  /// Returns generated strings for the current locale.
  AppLocalizations get translate => AppLocalizations.of(this)!;
}
