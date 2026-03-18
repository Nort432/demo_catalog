import 'package:demo_catalog/core/result/data_result.dart';
import 'package:demo_catalog/features/catalog/data/datasources/catalog_remote_data_source.dart';
import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';
import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  const CatalogRepositoryImpl({required this.remoteDataSource});

  final CatalogRemoteDataSource remoteDataSource;

  @override
  Future<DataResult<List<CatalogModel>>> getItems() async {
    try {
      final items = await remoteDataSource.fetchItems();
      return DataResult.success(items);
    } catch (error, stackTrace) {
      return DataResult.failure(error, stackTrace);
    }
  }
}
