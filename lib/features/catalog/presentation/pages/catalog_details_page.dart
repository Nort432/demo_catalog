import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';
import 'package:flutter/material.dart';

class CatalogDetailsPage extends StatelessWidget {
  const CatalogDetailsPage({super.key, required this.item});

  final CatalogModel item;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(item.name, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          Text(item.description),
          const SizedBox(height: 16),
          Text('Category: ${item.category}'),
          Text('Price: \$${item.price.toStringAsFixed(2)}'),
          Text('Rating: ${item.rating.toStringAsFixed(1)}'),
          if (item.discount != null) Text('Discount: ${item.discount}%'),
        ],
      ),
    );
  }
}
