abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';

  static const String home = '/home';
  static const String collections = '/collections';
  static const String collectionDetail = '/collections/:id';
  static const String history = '/history';
  static const String settings = '/settings';

  static const String requestBuilder = '/request-builder';
  static const String responseViewer = '/response-viewer';
  static const String environments = '/environments';
  static const String importExport = '/import-export';
  static const String proUpgrade = '/pro-upgrade';

  static String collectionDetailPath(String id) => '/collections/$id';
}
