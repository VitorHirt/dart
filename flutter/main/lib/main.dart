import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

List<String> pessoas = ['Vitor', 'Gabriel', 'Maria'];

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: pessoas.map((pessoas) => ListTile(
              title: Text(pessoas),
              leading: const Icon(Icons.person),
            )).toList(),
          ),
        ),
      ),
    );
  }
}