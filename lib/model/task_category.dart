import 'package:taskora/model/task_item.dart';

class TaskCategory {
  final int? id;
  final String title;
  final List<TaskItem> tasks;

  TaskCategory({
    this.id,
    required  this.title,
    List<TaskItem>? tasks,
  }): tasks = tasks ?? [];
}