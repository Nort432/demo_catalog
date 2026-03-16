import 'package:demo_catalog/app/theme/app_theme.dart';
import 'package:demo_catalog/features/catalog/presentation/pages/catalog_page.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Catalog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const CatalogPage(),
    );
  }
}
