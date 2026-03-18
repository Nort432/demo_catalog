import 'package:demo_catalog/core/result/data_result.dart';
import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';
import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:demo_catalog/features/catalog/presentation/pages/catalog_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeCatalogRepository implements CatalogRepository {
  _FakeCatalogRepository({required this.getItemsResult});

  final DataResult<List<CatalogModel>> getItemsResult;

  @override
  Future<DataResult<List<CatalogModel>>> getItems() async {
    return getItemsResult;
  }

  @override
  Future<DataResult<void>> setFavorite({
    required int itemId,
    required bool isFavorite,
  }) async {
    return DataResult.success(null);
  }
}

CatalogModel _item({required int id, required String name}) {
  return CatalogModel.fromJson({
    'id': id,
    'name': name,
    'description': 'Desc $id',
    'category': 'Tech',
    'price': 10,
    'rating': 4,
  });
}

void main() {
  testWidgets('CatalogPage renders list when loading succeeds', (
    WidgetTester tester,
  ) async {
    final repository = _FakeCatalogRepository(
      getItemsResult: DataResult.success([_item(id: 1, name: 'Item 1')]),
    );

    await tester.pumpWidget(
      MaterialApp(home: CatalogPage(repository: repository)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Item 1'), findsOneWidget);
    expect(find.byType(ListView), findsOneWidget);
  });

  testWidgets('CatalogPage renders empty state when list is empty', (
    WidgetTester tester,
  ) async {
    final repository = _FakeCatalogRepository(
      getItemsResult: DataResult.success(const <CatalogModel>[]),
    );

    await tester.pumpWidget(
      MaterialApp(home: CatalogPage(repository: repository)),
    );
    await tester.pumpAndSettle();

    expect(find.text('No items found.'), findsOneWidget);
  });

  testWidgets('CatalogPage renders error state when loading fails', (
    WidgetTester tester,
  ) async {
    final repository = _FakeCatalogRepository(
      getItemsResult: DataResult.failure(
        const FormatException('invalid payload'),
        StackTrace.current,
      ),
    );

    await tester.pumpWidget(
      MaterialApp(home: CatalogPage(repository: repository)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Could not parse catalog data.'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Назад'), findsOneWidget);
  });
}
