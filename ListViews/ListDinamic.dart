// Listas Dinamicas

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final List<String> frutas = const [
    'manzana',
    'plátano',
    'pera',
    'sandía',
    'melón'
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Lista dinámica')),
        body: ListView.builder(
          itemCount: frutas.length,
          itemBuilder: (context, index) {
            return ListTile(title: Text(frutas[index]));
          },
        ),
      ),
    );
  }
}