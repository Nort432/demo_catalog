import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:demo_catalog/features/catalog/presentation/providers/catalog_provider.dart';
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
        builder: (context, notifier, _) {
          if (notifier.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (notifier.errorMessage != null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(notifier.errorMessage!, textAlign: TextAlign.center),
                    const SizedBox(height: 12),
                    FilledButton(
                      onPressed: notifier.loadItems,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (notifier.items.isEmpty) {
            return const Center(child: Text('No items found.'));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: notifier.items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = notifier.items[index];
              return Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(12),
                  title: Text(item.name),
                  subtitle: Text(item.category),
                  trailing: const Icon(Icons.chevron_right),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
