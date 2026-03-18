class ApiEndpoints {
  const ApiEndpoints._();

  static const String successCatalogItemsUrl =
      'https://azulonstudio.github.io/azulon-flutter-test-api/api/items.json';
  static const String networkCatalogItemsUrl =
      'https://azulonstudio-network-fail.invalid/api/items.json';
  static const String notFoundCatalogItemsUrl =
      'https://httpbin.org/status/404';
  static const String serverCatalogItemsUrl =
      'https://httpbin.org/status/500';
  static const String parseCatalogItemsUrl = 'https://example.com/';
}
