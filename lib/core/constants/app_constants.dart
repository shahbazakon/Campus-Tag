/// Application-wide constants for configuration, routing, storage keys, UI defaults,
/// and validation rules.
class AppConstants {
  AppConstants._();

  // API configuration
  static const String apiBaseUrl =
      'https://sheets.googleapis.com/v4/spreadsheets';
  static const Duration apiTimeout = Duration(seconds: 20);
  static const int apiMaxRetries = 3;
  static const Duration apiRetryDelay = Duration(seconds: 2);

  // App configuration
  static const String appName = 'Student Management';
  static const String appVersion = '1.0.0';
  static const List<String> supportedLanguages = <String>['en', 'es'];
  static const String defaultLocale = 'en';

  // Storage keys
  static const String keyUserProfile = 'user_profile';
  static const String keyAuthToken = 'auth_token';
  static const String keyRefreshToken = 'refresh_token';
  static const String keyCachedStudents = 'cached_students';
  static const String keyThemeMode = 'theme_mode';

  // UI constants
  static const Duration animationFast = Duration(milliseconds: 150);
  static const Duration animationMedium = Duration(milliseconds: 250);
  static const Duration animationSlow = Duration(milliseconds: 400);
  static const double defaultPadding = 16;
  static const double defaultMargin = 16;
  static const double borderRadiusSmall = 8;
  static const double borderRadiusMedium = 12;
  static const double borderRadiusLarge = 20;
  static const double iconSizeSmall = 18;
  static const double iconSizeMedium = 24;
  static const double iconSizeLarge = 32;

  // Route names
  static const String routeSplash = '/';
  static const String routeHome = '/home';
  static const String routeDemo = '/demo';

  // Validation rules
  static const int nameMinLength = 2;
  static const int nameMaxLength = 50;
  static const int passwordMinLength = 8;
  static const int studentIdLength = 8;
  static final RegExp emailRegex = RegExp(r'^[\w\.-]+@[\w\.-]+\.[A-Za-z]{2,}$');
  static final RegExp phoneRegex = RegExp(r'^\+?[0-9]{7,15}$');
  static final RegExp studentIdRegex = RegExp(r'^[A-Z0-9]{6,10}$');
  static final RegExp rollNumberRegex = RegExp(r'^[0-9]{1,4}$');
}
