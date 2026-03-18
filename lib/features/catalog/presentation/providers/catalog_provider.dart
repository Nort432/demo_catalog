import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';
import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:flutter/foundation.dart';

class CatalogProvider extends ChangeNotifier {
  CatalogProvider({required this.repository});

  final CatalogRepository repository;

  bool isLoading = false;
  List<CatalogModel> items = const <CatalogModel>[];
  String? errorMessage;

  Future<void> loadItems() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    final result = await repository.getItems();

    if (result.isSuccess) {
      items = result.data ?? const <CatalogModel>[];
    } else if (result.isFailure) {
      items = const <CatalogModel>[];
      errorMessage = result.errorMessage;
    }

    isLoading = false;
    notifyListeners();
  }
}
