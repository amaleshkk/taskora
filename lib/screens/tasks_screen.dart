import 'package:material_ui/material_ui.dart';
import 'package:taskora/database/db_helper.dart';
import 'package:taskora/model/task_category.dart';
import 'package:taskora/screens/add_task_name_screen.dart';
import 'package:taskora/screens/task_detail_screen.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  List<TaskCategory> categories = [];

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await DbHelper.instance.getAllCategories();
    setState(() {
      categories = data;
    });
  }

  void addCategory(String taskTitle) {
    setState(() {
      categories.add(TaskCategory(title: taskTitle));
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF000000),
          centerTitle: true,
          title: Text('My tasks', style: TextStyle(fontFamily: 'Delius', fontSize: 30.0)),
        ),
        body: Padding(
          // padding: const EdgeInsets.all(8.0),
          padding: const EdgeInsetsGeometry.fromLTRB(0.0, 5.0, 0.0, 0.0),
          child: ListView.separated(
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Color(0xFF004D61),
                    borderRadius: BorderRadius.circular(14.0),
                  ),
                  child: ListTile(
                    title: Text(
                      categories[index].title,
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20.0),
                    ),
                    trailing: Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // todo: move to task list screen with the task name
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) =>
                              TaskDetailScreen(taskCategory: categories[index]),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 6.0);
            },
            itemCount: categories.length,
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: FloatingActionButton(
          backgroundColor: Color(0xFF464B71),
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
                  child: AddTaskScreen(onAddCategory: addCategory),
                ),
              ),
            );
          },
          child: Icon(Icons.add, size: 35.0),
        ),
      ),
    );
  }
}
