import 'package:shared_preferences/shared_preferences.dart';

class FavoritesLocalDataSource {
  const FavoritesLocalDataSource({required this.sharedPreferences});

  static const String _favoriteIdsKey = 'favorite_item_ids';

  final SharedPreferences sharedPreferences;

  Set<int> getFavoriteIds() {
    final rawIds =
        sharedPreferences.getStringList(_favoriteIdsKey) ?? const <String>[];

    return rawIds.map(int.tryParse).whereType<int>().toSet();
  }

  Future<void> setFavorite({required int itemId, required bool isFavorite}) {
    final favoriteIds = getFavoriteIds();

    if (isFavorite) {
      favoriteIds.add(itemId);
    } else {
      favoriteIds.remove(itemId);
    }

    final value = favoriteIds.map((id) => id.toString()).toList();
    return sharedPreferences.setStringList(_favoriteIdsKey, value);
  }
}
