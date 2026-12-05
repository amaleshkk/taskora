import 'package:material_ui/material_ui.dart';
import 'package:taskora/model/task_category.dart';
import 'package:taskora/model/task_item.dart';
import 'package:taskora/screens/add_task_detail_screen.dart';

class TaskDetailScreen extends StatefulWidget {
  const TaskDetailScreen({super.key, required this.taskCategory});

  final TaskCategory taskCategory;

  @override
  State<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends State<TaskDetailScreen> {
  void _addTask(String title) {
    setState(() {
      widget.taskCategory.tasks.add(TaskItem(title: title));
    });
  }

  void _toggleState(int index) {
    setState(() {
      final task = widget.taskCategory.tasks[index];
      widget.taskCategory.tasks[index] = task.copyWith(
        isCompleted: !task.isCompleted,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.taskCategory.title), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: ListView.separated(
          itemBuilder: (context, index) {
            return Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 8.0),
              child: Container(
                decoration: BoxDecoration(),
                child: ListTile(
                  enableFeedback: false,
                  title: Text(
                    widget.taskCategory.tasks[index].title,
                    style: TextStyle(
                      fontSize: 20.0,
                      decoration: widget.taskCategory.tasks[index].isCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      decorationThickness: 3.0
                    ),
                  ),
                  trailing: widget.taskCategory.tasks[index].isCompleted
                      ? Icon(
                          Icons.check_circle,
                          size: 25.0,
                          color: Colors.green,
                        )
                      : Icon(
                          Icons.circle_outlined,
                          size: 25.0,
                          color: Colors.red,
                        ),
                  onTap: () => _toggleState(index),
                ),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return const SizedBox(height: 10.0);
          },
          itemCount: widget.taskCategory.tasks.length,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFF004D61),
        shape: CircleBorder(),
        onPressed: () {
          // todo: implement new task name adding screen
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (context) => SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                // child: AddTaskDetailScreen(onAddCategory: addCategory,),
                child: AddTaskDetailScreen(onAddTask: _addTask),
              ),
            ),
          );
        },
        child: Icon(Icons.add, size: 35.0),
      ),
    );
  }
}
