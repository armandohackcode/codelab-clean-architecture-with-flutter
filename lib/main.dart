import 'package:flutter/material.dart';
import 'package:free_books/core/theme/app_theme.dart';
import 'package:free_books/ui/screens/home.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: AppTheme.getTheme(), home: Home());
  }
}
