import 'package:demo_catalog/core/network/api_endpoints.dart';
import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';
import 'package:dio/dio.dart';

class CatalogRemoteDataSource {
  const CatalogRemoteDataSource({required this.dio});

  final Dio dio;

  Future<List<CatalogModel>> fetchItems() async {
    final response = await dio.get(ApiEndpoints.catalogItems);
    final payload = response.data;

    final List<dynamic> rawItems;
    if (payload is List<dynamic>) {
      rawItems = payload;
    } else if (payload is Map<String, dynamic> &&
        payload['items'] is List<dynamic>) {
      rawItems = payload['items'] as List<dynamic>;
    } else {
      throw const FormatException('Unexpected catalog response format.');
    }

    return rawItems
        .whereType<Map<String, dynamic>>()
        .map(CatalogModel.fromJson)
        .toList();
  }
}
