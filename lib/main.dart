import 'package:flutter/material.dart';
import 'package:taskora/screens/tasks_list_screen.dart';

void main() {
  runApp(const Taskora());
}

class Taskora extends StatelessWidget {
  const Taskora({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.black),
      theme: ThemeData(fontFamily: 'Delius'),
      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        textTheme: ThemeData.dark().textTheme.apply(
          fontFamily: 'Delius'
        )
      ),
      home: TasksListScreen(),
    );
  }
}
