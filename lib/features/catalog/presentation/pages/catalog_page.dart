import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:demo_catalog/features/catalog/presentation/pages/catalog_details_page.dart';
import 'package:demo_catalog/features/catalog/presentation/providers/catalog_provider.dart';
import 'package:demo_catalog/features/catalog/presentation/widgets/catalog_item_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key, required this.repository});

  final CatalogRepository repository;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<CatalogProvider>(
      create: (_) => CatalogProvider(repository: repository)..loadItems(),
      child: const _CatalogView(),
    );
  }
}

class _CatalogView extends StatelessWidget {
  const _CatalogView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Catalog')),
      body: Consumer<CatalogProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.errorMessage != null) {
            return _CatalogErrorState(message: provider.errorMessage!);
          }

          if (provider.items.isEmpty) {
            return const Center(child: Text('No items found.'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: provider.items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = provider.items[index];
              return CatalogItemTile(
                item: item,
                onFavoriteTap: () async {
                  final isSuccess = await provider.toggleFavorite(item.id);
                  if (!isSuccess && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Could not update favorite state.'),
                      ),
                    );
                  }
                },
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ChangeNotifierProvider.value(
                        value: provider,
                        child: CatalogDetailsPage(itemId: item.id),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _CatalogErrorState extends StatelessWidget {
  const _CatalogErrorState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Назад'),
            ),
          ],
        ),
      ),
    );
  }
}
