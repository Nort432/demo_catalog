import 'package:demo_catalog/core/network/dio_client.dart';
import 'package:demo_catalog/features/catalog/data/datasources/catalog_remote_data_source.dart';
import 'package:demo_catalog/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';

class AppDependencies {
  AppDependencies._({required this.repository});

  final CatalogRepository repository;

  factory AppDependencies.create() {
    final dio = const DioClient().create();
    final remoteDataSource = CatalogRemoteDataSource(dio: dio);
    final repository = CatalogRepositoryImpl(remoteDataSource: remoteDataSource);

    return AppDependencies._(repository: repository);
  }
}
