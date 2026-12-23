abstract final class AppConstants {
  static const String appName = 'API Pocket';
  static const String appTagline = 'Your API testing workspace, anywhere.';
  static const String appVersion = '1.0.0';

  static const Duration defaultTimeout = Duration(seconds: 30);
  static const int maxHistoryRecords = 500;
  static const int maxResponseBytes = 5 * 1024 * 1024;
}
