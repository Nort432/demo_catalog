class CatalogModel {
  const CatalogModel({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.price,
    required this.rating,
    required this.discount,
  });

  final int id;
  final String name;
  final String description;
  final String category;
  final double price;
  final double rating;
  final int? discount;

  factory CatalogModel.fromJson(Map<String, dynamic> json) {
    return CatalogModel(
      id: _asInt(json['id']),
      name: json['name']?.toString() ?? 'Unnamed item',
      description: json['description']?.toString() ?? '',
      category: json['category']?.toString() ?? 'Uncategorized',
      price: _asDouble(json['price']),
      rating: _asDouble(json['rating']),
      discount: _asNullableInt(json['discount']),
    );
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
