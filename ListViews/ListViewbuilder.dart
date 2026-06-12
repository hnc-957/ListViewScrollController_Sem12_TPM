// ListView.builder.

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('ListView Builder')),
        body: ListView.builder(
          itemBuilder: (context, index) {
            return ListTile(title: Text('Ítem $index'));
          },
        ),
      ),
    );
  }
}