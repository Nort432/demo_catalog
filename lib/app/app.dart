import 'package:demo_catalog/app/theme/app_theme.dart';
import 'package:demo_catalog/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:demo_catalog/features/catalog/presentation/pages/catalog_page.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key, required this.repository});

  final CatalogRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Catalog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: CatalogPage(repository: repository),
    );
  }
}
