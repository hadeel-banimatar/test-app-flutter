// statistics_page.dart
import 'package:flutter/material.dart';
import 'models/task.dart';

class StatisticsPage extends StatelessWidget {
  const StatisticsPage({
    super.key,
    required this.tasks,
  });

  final List<Task> tasks;

  @override
  Widget build(BuildContext context) {
    final totalTasks = tasks.length;

    final completedTasks =
        tasks.where((task) => task.completed).length;

    final pendingTasks = totalTasks - completedTasks;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Statistics"),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Total Tasks: $totalTasks"),
            Text("Completed: $completedTasks"),
            Text("Pending: $pendingTasks"),
          ],
        ),
      ),
    );
  }
}