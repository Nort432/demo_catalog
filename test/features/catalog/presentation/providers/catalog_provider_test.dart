import 'package:demo_catalog/core/result/data_result.dart';
import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';
import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:demo_catalog/features/catalog/presentation/providers/catalog_provider.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeCatalogRepository implements CatalogRepository {
  FakeCatalogRepository({
    required this.getItemsHandler,
    required this.setFavoriteHandler,
  });

  final Future<DataResult<List<CatalogModel>>> Function() getItemsHandler;
  final Future<DataResult<void>> Function(int itemId, bool isFavorite)
      setFavoriteHandler;

  int? lastFavoriteItemId;
  bool? lastFavoriteValue;

  @override
  Future<DataResult<List<CatalogModel>>> getItems() {
    return getItemsHandler();
  }

  @override
  Future<DataResult<void>> setFavorite({
    required int itemId,
    required bool isFavorite,
  }) {
    lastFavoriteItemId = itemId;
    lastFavoriteValue = isFavorite;
    return setFavoriteHandler(itemId, isFavorite);
  }
}

CatalogModel _item({required int id, bool isFavorite = false}) {
  return CatalogModel.fromJson({
    'id': id,
    'name': 'Item $id',
    'description': 'Desc $id',
    'category': 'Tech',
    'price': 10,
    'rating': 4,
  }).copyWith(isFavorite: isFavorite);
}

void main() {
  test('loadItems success populates items and clears error', () async {
    final repository = FakeCatalogRepository(
      getItemsHandler: () async => DataResult.success([_item(id: 1)]),
      setFavoriteHandler: (itemId, isFavorite) async => DataResult.success(null),
    );

    final provider = CatalogProvider(repository: repository);

    await provider.loadItems();

    expect(provider.isLoading, isFalse);
    expect(provider.errorMessage, isNull);
    expect(provider.items.length, 1);
    expect(provider.items.first.id, 1);
  });

  test('loadItems failure sets error and empties items', () async {
    final repository = FakeCatalogRepository(
      getItemsHandler: () async => DataResult.failure(
        const FormatException('bad payload'),
        StackTrace.current,
      ),
      setFavoriteHandler: (itemId, isFavorite) async => DataResult.success(null),
    );

    final provider = CatalogProvider(repository: repository);

    await provider.loadItems();

    expect(provider.isLoading, isFalse);
    expect(provider.items, isEmpty);
    expect(provider.errorMessage, 'Could not parse catalog data.');
  });

  test('toggleFavorite success updates item and calls repository', () async {
    final repository = FakeCatalogRepository(
      getItemsHandler: () async => DataResult.success([_item(id: 1)]),
      setFavoriteHandler: (itemId, isFavorite) async => DataResult.success(null),
    );

    final provider = CatalogProvider(repository: repository);
    await provider.loadItems();

    final result = await provider.toggleFavorite(1);

    expect(result, isTrue);
    expect(provider.items.first.isFavorite, isTrue);
    expect(repository.lastFavoriteItemId, 1);
    expect(repository.lastFavoriteValue, isTrue);
  });

  test('toggleFavorite failure rolls back optimistic state', () async {
    final repository = FakeCatalogRepository(
      getItemsHandler: () async => DataResult.success([_item(id: 1)]),
      setFavoriteHandler: (itemId, isFavorite) async => DataResult.failure(
        Exception('write failed'),
        StackTrace.current,
      ),
    );

    final provider = CatalogProvider(repository: repository);
    await provider.loadItems();

    final result = await provider.toggleFavorite(1);

    expect(result, isFalse);
    expect(provider.items.first.isFavorite, isFalse);
  });
}
