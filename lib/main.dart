// main.dart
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
        appBar: AppBar(
          title: const Text('My Tasks'),
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
              children: [
                  Icon(Icons.home),
                  Text("Home"),
                ],
              ),
              Text('My First Flutter App ',
              ),
              Text("Name"
              ),
              Text("Hadeel"),
              Text("Developer"),
            ],
          ),
          
         
        ),
      ),
    );
  }
}