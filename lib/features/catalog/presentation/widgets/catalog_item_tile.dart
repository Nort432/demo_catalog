import 'package:demo_catalog/features/catalog/data/models/catalog_model.dart';
import 'package:flutter/material.dart';

class CatalogItemTile extends StatelessWidget {
  const CatalogItemTile({
    super.key,
    required this.item,
    required this.onTap,
  });

  final CatalogModel item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.all(12),
        title: Text(item.name),
        subtitle: Text('${item.category} • \$${item.price.toStringAsFixed(2)}'),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
