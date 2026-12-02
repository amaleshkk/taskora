class TaskItem {
  final int? id;
  final int? categoryId;
  final String title;
  final bool isCompleted;

  TaskItem({
    this.id,
    this.categoryId,
    required this.title,
    this.isCompleted = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'categoryId': categoryId,
      'title': title,
      'isCompleted': isCompleted ? 1 : 0,
    };
  }

  factory TaskItem.fromMap(Map<String, dynamic> map) {
    return TaskItem(
      id: map['id'],
      categoryId: map['categoryId'],
      title: map['title'],
      isCompleted: map['isCompleted'],
    );
  }
}
