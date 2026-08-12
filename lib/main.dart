// main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const HomePage());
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
  List<String> tasks = ["Study Flutter", "Learn Dart"];
  final TextEditingController taskController =
      TextEditingController(); //variable
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 40),
            child: Row(children: [Icon(Icons.home), Text("Home")]),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(tasks[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () {
                      setState(() { //(set state)to update screen after delete 
                        tasks.removeAt(index);//احذف الـ Task الموجودة في المكان اللي ضغطت عليه.
                      });
                    },
                  ),
                );
                
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        // onPressed: () {
        //   setState(() {
        //     count++;
        //   });
        // },
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: const Text("Add Task"),
                content: TextField(
                controller: taskController,
                decoration: const InputDecoration(
                  hintText: "Enter task",
                ),
              ),
              //to make add 
              actions: [
                TextButton(
                  onPressed: () {
                    taskController.clear();
                    Navigator.pop(context);
                  },
                  child: const Text("Cancel"),
                ),
                TextButton(
                  // onPressed: () {
                  //   final task = taskController.text;

                  //   setState(() {
                  //     tasks.add(task);
                  //   });

                  //   taskController.clear();
                  //   Navigator.pop(context);
                  // },
                  //Add Validation
                  onPressed: () {
                    final task = taskController.text.trim();

                    if (task.isEmpty) {
                      return;
                    }

                    setState(() {
                      tasks.add(task);
                    });

                    taskController.clear();
                    Navigator.pop(context);
                  },
                  child: const Text("Add"),
                ),
              ],
              );
            },
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
