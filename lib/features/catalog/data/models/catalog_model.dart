class CatalogModel {
  const CatalogModel({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.categoryImageAsset,
    required this.isFavorite,
    required this.price,
    required this.rating,
    required this.discount,
  });

  final int id;
  final String name;
  final String description;
  final String category;
  final String categoryImageAsset;
  final bool isFavorite;
  final double price;
  final double rating;
  final int? discount;

  factory CatalogModel.fromJson(Map<String, dynamic> json) {
    final category = json['category']?.toString().trim() ?? 'Unknown';

    return CatalogModel(
      id: _asInt(json['id']),
      name: json['name']?.toString() ?? 'Unnamed item',
      description: json['description']?.toString() ?? '',
      category: category,
      categoryImageAsset: _parseCategoryImageAsset(category),
      isFavorite: false,
      price: _asDouble(json['price']),
      rating: _asDouble(json['rating']),
      discount: _asNullableInt(json['discount']),
    );
  }

  CatalogModel copyWith({
    bool? isFavorite,
  }) {
    return CatalogModel(
      id: id,
      name: name,
      description: description,
      category: category,
      categoryImageAsset: categoryImageAsset,
      isFavorite: isFavorite ?? this.isFavorite,
      price: price,
      rating: rating,
      discount: discount,
    );
  }

  static String _parseCategoryImageAsset(String category) {
    final normalized = category.trim().toLowerCase().replaceAll(' ', '_');
    return 'assets/images/$normalized.png';
  }

  static int _asInt(dynamic value, {int fallback = 0}) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(value) ?? fallback;
    }
    return fallback;
  }

  static double _asDouble(dynamic value, {double fallback = 0}) {
    if (value is double) {
      return value;
    }
    if (value is num) {
      return value.toDouble();
    }
    if (value is String) {
      return double.tryParse(value) ?? fallback;
    }
    return fallback;
  }

  static int? _asNullableInt(dynamic value) {
    if (value == null) {
      return null;
    }
    return _asInt(value);
  }
}
