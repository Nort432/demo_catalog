import 'package:demo_catalog/core/network/api_endpoints.dart';
import 'package:demo_catalog/features/catalog/data/datasources/catalog_remote_data_source.dart';
import 'package:demo_catalog/features/catalog/data/repositories/catalog_repository_impl.dart';
import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:dio/dio.dart';

class AppDependencies {
  AppDependencies() : _dio = Dio();

  final Dio _dio;

  CatalogRepository successRepository() {
    return _repositoryForUrl(ApiEndpoints.successCatalogItemsUrl);
  }

  CatalogRepository networkErrorRepository() {
    return _repositoryForUrl(ApiEndpoints.networkCatalogItemsUrl);
  }

  CatalogRepository notFoundRepository() {
    return _repositoryForUrl(ApiEndpoints.notFoundCatalogItemsUrl);
  }

  CatalogRepository serverErrorRepository() {
    return _repositoryForUrl(ApiEndpoints.serverCatalogItemsUrl);
  }

  CatalogRepository parseErrorRepository() {
    return _repositoryForUrl(ApiEndpoints.parseCatalogItemsUrl);
  }

  CatalogRepository _repositoryForUrl(String itemsUrl) {
    final dataSource = CatalogRemoteDataSource(dio: _dio, itemsUrl: itemsUrl);
    return CatalogRepositoryImpl(remoteDataSource: dataSource);
  }
}
