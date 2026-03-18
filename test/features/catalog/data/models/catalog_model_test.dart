import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CatalogModel.fromJson', () {
    test('parses core fields and computes normalized category image path', () {
      final model = CatalogModel.fromJson({
        'id': 7,
        'name': 'Lamp',
        'description': 'Desk lamp',
        'category': 'Home Office',
        'price': 49.99,
        'rating': 4.7,
        'discount': 10,
      });

      expect(model.id, 7);
      expect(model.name, 'Lamp');
      expect(model.category, 'Home Office');
      expect(model.categoryImageAsset, 'assets/images/home_office.png');
      expect(model.price, 49.99);
      expect(model.rating, 4.7);
      expect(model.discount, 10);
      expect(model.isFavorite, isFalse);
    });

    test('safely converts numeric values from strings', () {
      final model = CatalogModel.fromJson({
        'id': '12',
        'name': 'Bottle',
        'description': 'Travel bottle',
        'category': 'Outdoor',
        'price': '19.99',
        'rating': '4.4',
        'discount': '5',
      });

      expect(model.id, 12);
      expect(model.price, 19.99);
      expect(model.rating, 4.4);
      expect(model.discount, 5);
    });
  });

  test('copyWith updates only favorite state', () {
    final initial = CatalogModel.fromJson({
      'id': 1,
      'name': 'Earbuds',
      'description': 'Wireless earbuds',
      'category': 'Tech',
      'price': 89.99,
      'rating': 4.5,
    });

    final updated = initial.copyWith(isFavorite: true);

    expect(initial.isFavorite, isFalse);
    expect(updated.isFavorite, isTrue);
    expect(updated.id, initial.id);
    expect(updated.name, initial.name);
    expect(updated.categoryImageAsset, initial.categoryImageAsset);
  });
}
