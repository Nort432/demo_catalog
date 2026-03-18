import 'package:demo_catalog/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('getFavoriteIds ignores invalid ids and returns parsed set', () async {
    SharedPreferences.setMockInitialValues({
      'favorite_item_ids': ['1', 'bad', '2'],
    });

    final prefs = await SharedPreferences.getInstance();
    final dataSource = FavoritesLocalDataSource(sharedPreferences: prefs);

    final ids = dataSource.getFavoriteIds();

    expect(ids, {1, 2});
  });

  test('setFavorite adds and removes ids in local storage', () async {
    SharedPreferences.setMockInitialValues({});

    final prefs = await SharedPreferences.getInstance();
    final dataSource = FavoritesLocalDataSource(sharedPreferences: prefs);

    await dataSource.setFavorite(itemId: 10, isFavorite: true);
    await dataSource.setFavorite(itemId: 20, isFavorite: true);
    await dataSource.setFavorite(itemId: 10, isFavorite: false);

    expect(dataSource.getFavoriteIds(), {20});
  });
}
