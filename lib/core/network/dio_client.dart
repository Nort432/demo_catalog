import 'package:demo_catalog/core/network/api_endpoints.dart';
import 'package:dio/dio.dart';

class DioClient {
  const DioClient();

  Dio create() {
    return Dio(BaseOptions(baseUrl: ApiEndpoints.baseUrl));
  }
}
