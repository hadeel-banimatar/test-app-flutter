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
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  //عدي شاشة اسمها هوم ومحتواها ممكن يتغير
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int count = 0; //my state
  List<String> tasks = [
     "Study Flutter",
     "Learn Dart",
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // body: Center(child: Text('$count')),
      // body: ListView.builder(
      //   itemCount: tasks.length,
      //   itemBuilder: (context, index) {
      //     return ListTile(
      //       title: Text(tasks[index]),
      //     );
      //   },
      // ),
      body: Column(
        children: [
         Padding(
          padding: const EdgeInsets.only(top: 40),
          child: Row(
            children: [
              Icon(Icons.home),
              Text("Home"),
            ],
          ),
        ),

          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(tasks[index]),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            count++;
          });
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
