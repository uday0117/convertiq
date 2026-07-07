import 'package:convertiq/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

/// Supported app locales and display metadata.
abstract final class AppLocaleOptions {
  static const String systemKey = 'system';

  static const List<LocaleOption> options = [
    LocaleOption(key: systemKey, locale: null),
    LocaleOption(key: 'en', locale: Locale('en')),
    LocaleOption(key: 'es', locale: Locale('es')),
    LocaleOption(key: 'fr', locale: Locale('fr')),
    LocaleOption(key: 'de', locale: Locale('de')),
    LocaleOption(key: 'hi', locale: Locale('hi')),
  ];

  static Locale? localeForKey(String key) {
    for (final option in options) {
      if (option.key == key) return option.locale;
    }
    return null;
  }

  static String labelForKey(String key, AppLocalizations l10n) {
    return switch (key) {
      systemKey => l10n.systemDefault,
      'en' => l10n.english,
      'es' => l10n.spanish,
      'fr' => l10n.french,
      'de' => l10n.german,
      'hi' => l10n.hindi,
      _ => key,
    };
  }
}

class LocaleOption {
  const LocaleOption({required this.key, required this.locale});

  final String key;
  final Locale? locale;
}
