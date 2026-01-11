import 'dart:ui' as ui;

/// Provides utilities for reading the device's current language and locale.
class DeviceLanguageService {
  /// Returns the current [ui.Locale] reported by the platform dispatcher.
  static ui.Locale getCurrentLocale() {
    return ui.PlatformDispatcher.instance.locale;
  }

  /// Returns the current ISO 639-1 language code, e.g. "en", "vi", "th".
  static String getCurrentLanguageCode() {
    return getCurrentLocale().languageCode;
  }

  /// Returns the current region/country code if available, e.g. "US", "VN".
  static String getCurrentCountryCode() {
    return getCurrentLocale().countryCode ?? '';
  }

  /// Returns the locale as a BCP-47 language tag, e.g. "en-US".
  static String getBcp47Tag() {
    final ui.Locale locale = getCurrentLocale();
    return locale.toLanguageTag();
  }
}


