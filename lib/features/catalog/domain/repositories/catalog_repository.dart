import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';

abstract class CatalogRepository {
  Future<List<CatalogModel>> getItems();
}
