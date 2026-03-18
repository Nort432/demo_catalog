import 'package:demo_catalog/core/result/data_result.dart';
import 'package:demo_catalog/features/catalog/data/datasources/catalog_remote_data_source.dart';
import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';
import 'package:demo_catalog/features/favorites/data/datasources/favorites_local_data_source.dart';
import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  const CatalogRepositoryImpl({
    required this.remoteDataSource,
    required this.favoritesLocalDataSource,
  });

  final CatalogRemoteDataSource remoteDataSource;
  final FavoritesLocalDataSource favoritesLocalDataSource;

  @override
  Future<DataResult<List<CatalogModel>>> getItems() async {
    try {
      final items = await remoteDataSource.fetchItems();
      final favoriteIds = favoritesLocalDataSource.getFavoriteIds();

      final syncedItems = items
          .map((item) => item.copyWith(isFavorite: favoriteIds.contains(item.id)))
          .toList();

      return DataResult.success(syncedItems);
    } catch (error, stackTrace) {
      return DataResult.failure(error, stackTrace);
    }
  }

  @override
  Future<DataResult<void>> setFavorite({
    required int itemId,
    required bool isFavorite,
  }) async {
    try {
      await favoritesLocalDataSource.setFavorite(
        itemId: itemId,
        isFavorite: isFavorite,
      );
      return DataResult.success(null);
    } catch (error, stackTrace) {
      return DataResult.failure(error, stackTrace);
    }
  }
}
