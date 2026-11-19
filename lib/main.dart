import 'package:material_ui/material_ui.dart';
import 'package:taskora/screens/tasks_screen.dart';

void main() {
  runApp(const Taskora());
}

class Taskora extends StatelessWidget {
  const Taskora({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark().copyWith(
        textTheme: ThemeData.dark().textTheme.apply(fontFamily: 'Delius'),
      ),
      home: TasksScreen(),
    );
  }
}
