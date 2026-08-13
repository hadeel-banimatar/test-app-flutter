// models/task.dart
class Task {
  String title;
  bool completed;

  Task({
    required this.title,
    this.completed = false,
  });
}