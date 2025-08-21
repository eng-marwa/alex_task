import 'package:alex_task/alex_app.dart';
import 'package:alex_task/core/di/module.dart';
import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  runApp(const AlexApp());
}
