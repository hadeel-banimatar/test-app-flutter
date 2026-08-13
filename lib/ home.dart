//  home_page.dart
import 'package:flutter/material.dart';
import 'models/task.dart';
import 'statistics_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Task> tasks = [];

  final TextEditingController taskController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Tasks"),
        actions: [
          IconButton(
            icon: const Icon(Icons.bar_chart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StatisticsPage(
                    tasks: tasks,
                  ),
                ),
              );
            },
          ),
        ],
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 40),
            child: Row(
              children: [
                const Icon(Icons.home),
                const Text("Home"),
              ],
            ),
          ),

          Expanded(
            child: tasks.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.task_alt,
                          size: 60,
                        ),
                        SizedBox(height: 12),
                        Text(
                          "No tasks yet",
                          style: TextStyle(fontSize: 20),
                        ),
                        SizedBox(height: 4),
                        Text("Add your first task!"),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      return CheckboxListTile(
                        title: Text(tasks[index].title),

                        value: tasks[index].completed,

                        onChanged: (bool? newValue) {
                          setState(() {
                            tasks[index].completed =
                                newValue ?? false;
                          });
                        },

                        secondary: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Edit
                            IconButton(
                              icon: const Icon(Icons.edit),
                              onPressed: () {
                                final editController =
                                    TextEditingController(
                                  text: tasks[index].title,
                                );

                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text("Edit Task"),
                                      content: TextField(
                                        controller: editController,
                                        decoration:
                                            const InputDecoration(
                                          hintText: "Edit task",
                                        ),
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child:
                                              const Text("Cancel"),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            final updatedTask =
                                                editController.text
                                                    .trim();

                                            if (updatedTask.isEmpty) {
                                              return;
                                            }

                                            setState(() {
                                              tasks[index].title =
                                                  updatedTask;
                                            });

                                            Navigator.pop(context);
                                          },
                                          child:
                                              const Text("Save"),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),

                            // Delete
                            IconButton(
                              icon: const Icon(Icons.delete),
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AlertDialog(
                                      title: const Text(
                                        "Delete Task",
                                      ),
                                      content: const Text(
                                        "Are you sure you want to delete this task?",
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(context);
                                          },
                                          child:
                                              const Text("Cancel"),
                                        ),
                                        TextButton(
                                          onPressed: () {
                                            setState(() {
                                              tasks.removeAt(index);
                                            });

                                            Navigator.pop(context);
                                          },
                                          child:
                                              const Text("Delete"),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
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
                actions: [
                  TextButton(
                    onPressed: () {
                      taskController.clear();
                      Navigator.pop(context);
                    },
                    child: const Text("Cancel"),
                  ),
                  TextButton(
                    onPressed: () {
                      final task =
                          taskController.text.trim();

                      if (task.isEmpty) {
                        return;
                      }

                      setState(() {
                        tasks.add(
                          Task(title: task),
                        );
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