import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';
import 'package:dio/dio.dart';

class CatalogRemoteDataSource {
  const CatalogRemoteDataSource({required this.dio, required this.itemsUrl});

  final Dio dio;
  final String itemsUrl;

  Future<List<CatalogModel>> fetchItems() async {
    final response = await dio.get(itemsUrl);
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
