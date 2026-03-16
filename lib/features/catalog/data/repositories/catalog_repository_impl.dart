import 'package:demo_catalog/features/catalog/data/datasources/catalog_remote_data_source.dart';
import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';
import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  const CatalogRepositoryImpl({required this.remoteDataSource});

  final CatalogRemoteDataSource remoteDataSource;

  @override
  Future<List<CatalogModel>> getItems() {
    return remoteDataSource.fetchItems();
  }
}
