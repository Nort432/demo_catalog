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
    } else {
      items = const <CatalogModel>[];
      errorMessage = result.errorMessage;
    }

    isLoading = false;
    notifyListeners();
  }

  CatalogModel? findItemById(int id) {
    final index = items.indexWhere((item) => item.id == id);
    if (index == -1) {
      return null;
    }
    return items[index];
  }

  Future<bool> toggleFavorite(int itemId) async {
    final index = items.indexWhere((item) => item.id == itemId);
    if (index == -1) {
      return false;
    }

    final currentItem = items[index];
    final nextFavoriteValue = !currentItem.isFavorite;

    final updatedItems = List<CatalogModel>.from(items);
    updatedItems[index] = currentItem.copyWith(isFavorite: nextFavoriteValue);
    items = updatedItems;
    notifyListeners();

    final result = await repository.setFavorite(
      itemId: itemId,
      isFavorite: nextFavoriteValue,
    );

    if (result.isFailure) {
      final rollbackItems = List<CatalogModel>.from(items);
      rollbackItems[index] = currentItem;
      items = rollbackItems;
      notifyListeners();
      return false;
    }

    return true;
  }
}
