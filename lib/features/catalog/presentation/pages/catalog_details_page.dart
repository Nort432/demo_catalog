import 'package:demo_catalog/features/catalog/presentation/providers/catalog_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CatalogDetailsPage extends StatelessWidget {
  const CatalogDetailsPage({super.key, required this.itemId});

  final int itemId;

  @override
  Widget build(BuildContext context) {
    return Consumer<CatalogProvider>(
      builder: (context, provider, _) {
        final item = provider.findItemById(itemId);
        if (item == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Item Details')),
            body: const Center(child: Text('Item not found.')),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(item.name),
            actions: [
              IconButton(
                onPressed: () async {
                  final isSuccess = await provider.toggleFavorite(item.id);
                  if (!isSuccess && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Could not update favorite state.'),
                      ),
                    );
                  }
                },
                icon: Icon(
                  item.isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: item.isFavorite ? Colors.red : null,
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  item.categoryImageAsset,
                  height: 220,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Image.asset(
                      'assets/images/no_image_placeholder.png',
                      height: 220,
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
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
      },
    );
  }
}
