import 'package:flutter/material.dart';

class NotFoundPage extends StatelessWidget {
  final String? message;
  const NotFoundPage({super.key, this.message});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Not found')),
      body: Center(child: Text(message ?? 'The route does not exist.')),
    );
  }
}
