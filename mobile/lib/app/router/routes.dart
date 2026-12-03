/// Rota yollarının tek kaynağı. Ekranlarda yol metni elle yazılmaz.
abstract final class Routes {
  static const String home = '/home';
  static const String builder = '/builder';
  static const String recommend = '/recommend';
  static const String watchlist = '/watchlist';
  static const String profile = '/profile';
  static const String search = '/search';
  static const String productPattern = '/products/:id';

  static String searchInCategory(String category) =>
      Uri(path: search, queryParameters: {'category': category}).toString();

  static String product(String id) => '/products/${Uri.encodeComponent(id)}';
}
