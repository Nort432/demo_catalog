import 'package:demo_catalog/app/app_dependencies.dart';
import 'package:demo_catalog/app/theme/app_theme.dart';
import 'package:demo_catalog/features/home/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key, required this.dependencies});

  final AppDependencies dependencies;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Catalog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: HomePage(dependencies: dependencies),
    );
  }
}
