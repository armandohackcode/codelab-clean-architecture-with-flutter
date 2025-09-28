import 'package:flutter/material.dart';

class BadRoutePage extends StatelessWidget {
  final String message;
  const BadRoutePage(this.message, {super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Invalid route')),
      body: Center(child: Text(message)),
    );
  }
}
