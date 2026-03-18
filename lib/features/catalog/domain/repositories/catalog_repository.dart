import 'package:demo_catalog/core/result/data_result.dart';
import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';

abstract class CatalogRepository {
  Future<DataResult<List<CatalogModel>>> getItems();
  Future<DataResult<void>> setFavorite({
    required int itemId,
    required bool isFavorite,
  });
}
