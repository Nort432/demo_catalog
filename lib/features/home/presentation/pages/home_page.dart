import 'package:demo_catalog/app/app_dependencies.dart';
import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:demo_catalog/features/catalog/presentation/pages/catalog_page.dart';
import 'package:demo_catalog/features/home/presentation/widgets/scenario_button.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.dependencies});

  final AppDependencies dependencies;

  void _openCatalog(BuildContext context, CatalogRepository repository) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CatalogPage(repository: repository),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Azulon Demo Flow')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Welcome to Azulon Studio test task demo',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            ScenarioButton(
              title: 'Success',
              onPressed: () =>
                  _openCatalog(context, dependencies.successRepository()),
            ),
            const SizedBox(height: 10),
            ScenarioButton(
              title: 'Network Error',
              onPressed: () =>
                  _openCatalog(context, dependencies.networkErrorRepository()),
            ),
            const SizedBox(height: 10),
            ScenarioButton(
              title: '404 Not Found',
              onPressed: () =>
                  _openCatalog(context, dependencies.notFoundRepository()),
            ),
            const SizedBox(height: 10),
            ScenarioButton(
              title: 'Server Error',
              onPressed: () =>
                  _openCatalog(context, dependencies.serverErrorRepository()),
            ),
            const SizedBox(height: 10),
            ScenarioButton(
              title: 'Parse Error',
              onPressed: () =>
                  _openCatalog(context, dependencies.parseErrorRepository()),
            ),
          ],
        ),
      ),
    );
  }
}
