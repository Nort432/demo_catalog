import 'package:demo_catalog/app/app.dart';
import 'package:demo_catalog/app/app_dependencies.dart';
import 'package:flutter/material.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dependencies = await AppDependencies.create();
  runApp(App(dependencies: dependencies));
}
