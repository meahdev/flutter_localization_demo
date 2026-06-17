import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app/localization/generated/app_localizations.dart';
import 'app/localization/localization_extension.dart';

void main() {
  runApp(const LocalizationDemoApp());
}

/// Root widget that owns the active demo locale.
class LocalizationDemoApp extends StatefulWidget {
  const LocalizationDemoApp({super.key});

  @override
  State<LocalizationDemoApp> createState() => _LocalizationDemoAppState();
}

class _LocalizationDemoAppState extends State<LocalizationDemoApp> {
  Locale _locale = const Locale('en');

  void _changeLocale(Locale locale) {
    setState(() => _locale = locale);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: _locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: DemoHomeScreen(
        selectedLocale: _locale,
        onLocaleChanged: _changeLocale,
      ),
    );
  }
}

/// Home screen that demonstrates generated localized strings.
class DemoHomeScreen extends StatelessWidget {
  const DemoHomeScreen({
    super.key,
    required this.selectedLocale,
    required this.onLocaleChanged,
  });

  final Locale selectedLocale;
  final ValueChanged<Locale> onLocaleChanged;

  @override
  Widget build(BuildContext context) {
    final t = context.translate;

    return Scaffold(
      appBar: AppBar(title: Text(t.appTitle)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            t.headline,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Text(
            t.subtitle,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 24),
          LanguageSelector(
            selectedLocale: selectedLocale,
            onLocaleChanged: onLocaleChanged,
          ),
          const SizedBox(height: 24),
          InfoCard(
            title: t.welcomeUser('Asha'),
            message: t.itemCount(3),
          ),
          const SizedBox(height: 16),
          InfoCard(
            title: t.emptyStateTitle,
            message: t.emptyStateMessage,
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () {},
            child: Text(t.primaryAction),
          ),
        ],
      ),
    );
  }
}

/// Dropdown that changes the active locale for the demo app.
class LanguageSelector extends StatelessWidget {
  const LanguageSelector({
    super.key,
    required this.selectedLocale,
    required this.onLocaleChanged,
  });

  final Locale selectedLocale;
  final ValueChanged<Locale> onLocaleChanged;

  static const _languages = <String, Locale>{
    'English': Locale('en'),
    'Español': Locale('es'),
    'Français': Locale('fr'),
    'Deutsch': Locale('de'),
    'हिन्दी': Locale('hi'),
  };

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: InputDecoration(
        labelText: context.translate.selectedLanguage,
        border: const OutlineInputBorder(),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Locale>(
          value: selectedLocale,
          isExpanded: true,
          items: _languages.entries
              .map(
                (entry) => DropdownMenuItem<Locale>(
                  value: entry.value,
                  child: Text(entry.key),
                ),
              )
              .toList(),
          onChanged: (locale) {
            if (locale != null) onLocaleChanged(locale);
          },
        ),
      ),
    );
  }
}

/// Small reusable card for localized content examples.
class InfoCard extends StatelessWidget {
  const InfoCard({
    super.key,
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text(message),
          ],
        ),
      ),
    );
  }
}
