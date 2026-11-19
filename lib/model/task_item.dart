class TaskItem {
  final int? id;
  final String title;
  final bool isCompleted;

  TaskItem({
    this.id,
    required this.title,
    this.isCompleted = false
  });
}