import 'package:flutter/material.dart';

class TasksScreen extends StatelessWidget {
  TasksScreen({super.key});

  final List<String> tasksList = [];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFF000000),
          centerTitle: true,
          title: Text('My tasks', style: TextStyle(fontFamily: 'Delius')),
        ),
        body: ListView.separated(
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Container(
                decoration: BoxDecoration(
                  color: Color(0xFF004D61),
                  borderRadius: BorderRadius.circular(30.0),
                ),
                child: ListTile(
                  title: Text(
                    'First Task',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    // todo: move to task list screen with the task name
                  },
                ),
              ),
            );
          },
          separatorBuilder: (context, index) {
            return const SizedBox(height: 10.0);
          },
          itemCount: tasksList.length,
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        floatingActionButton: FloatingActionButton(
          backgroundColor: Color(0xFF004D61),
          shape: CircleBorder(),
          onPressed: () {
            // todo: implement new task name adding screen
          },
          child: Icon(Icons.add, size: 35.0),
        ),
      ),
    );
  }
}
