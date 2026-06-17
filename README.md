# Flutter Localization Demo

A small production-style Flutter localization demo using ARB files, generated strings, context extensions, placeholders, plurals, and runtime language switching.

This project is intentionally simple so the localization structure is easy to understand and reuse in real Flutter apps.

## What This Demo Shows

- ARB-based localization
- `l10n.yaml` configuration
- Generated `AppLocalizations`
- `context.translate` extension
- Multiple supported languages
- Placeholder values
- Plural strings
- Runtime language switching
- Android/iOS-ready Flutter project structure
- Basic widget tests for localized UI

## Supported Languages

- English
- Spanish
- French
- German
- Hindi

## Project Structure

```text
lib/
  app/
    localization/
      generated/
        app_localizations.dart
        app_localizations_en.dart
        app_localizations_es.dart
        app_localizations_fr.dart
        app_localizations_de.dart
        app_localizations_hi.dart
      l10n/
        intl_en.arb
        intl_es.arb
        intl_fr.arb
        intl_de.arb
        intl_hi.arb
      localization_extension.dart
  main.dart

l10n.yaml
pubspec.yaml
test/widget_test.dart
```

## Setup

```bash
flutter pub get
flutter gen-l10n
```

## Run

```bash
flutter run
```

To choose a specific device:

```bash
flutter devices
flutter run -d <device_id>
```

## Verify

```bash
dart analyze
flutter test
```

Expected result:

```text
No issues found!
All tests passed!
```

## How Localization Works

The app stores source strings in ARB files:

```text
lib/app/localization/l10n/intl_en.arb
lib/app/localization/l10n/intl_es.arb
lib/app/localization/l10n/intl_fr.arb
lib/app/localization/l10n/intl_de.arb
lib/app/localization/l10n/intl_hi.arb
```

Flutter generates strongly typed Dart localization classes into:

```text
lib/app/localization/generated/
```

Widgets access strings through:

```dart
context.translate.appTitle
context.translate.welcomeUser('Asha')
context.translate.itemCount(3)
```

The extension is defined in:

```text
lib/app/localization/localization_extension.dart
```

## How to Add a New String

1. Add the key to `intl_en.arb`.
2. Add the same key to every translated ARB file.
3. Run:

```bash
flutter gen-l10n
```

4. Use the generated getter in Flutter:

```dart
Text(context.translate.primaryAction)
```

## How to Add a New Language

Example: add Italian.

1. Create:

```text
lib/app/localization/l10n/intl_it.arb
```

2. Add the same keys as `intl_en.arb`.
3. Set the locale:

```json
{
  "@@locale": "it",
  "appTitle": "Demo di localizzazione"
}
```

4. Run:

```bash
flutter gen-l10n
```

5. Confirm `AppLocalizations.supportedLocales` includes `Locale('it')`.
6. Add the language to the demo dropdown in `LanguageSelector`.

## Important Notes

- Do not manually edit generated files.
- Keep all ARB files using the same keys.
- Use placeholders instead of string concatenation.
- Use plurals for counts.
- Keep user-facing text out of widgets.
- Test long translated text on small screens.

## Useful Commands

```bash
flutter pub get
flutter gen-l10n
dart analyze
flutter test
flutter run
```
