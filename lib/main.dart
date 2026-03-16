import 'package:demo_catalog/app/app.dart';
import 'package:demo_catalog/app/app_dependencies.dart';
import 'package:flutter/material.dart';

void main() {
  final dependencies = AppDependencies.create();
  runApp(App(repository: dependencies.repository));
}
