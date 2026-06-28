import 'package:flutter/material.dart';
import 'package:todo_app/models/task.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: TodoHomePage(),
    );
  }
}

class TodoHomePage extends StatefulWidget {
  const TodoHomePage({super.key});

  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

class _TodoHomePageState extends State<TodoHomePage> {

  final List<Task> _tasks = [
    Task(title: 'Buy groceries', description: 'Milk, Eggs, Bread'),
    Task(title: 'Finish Flutter Lesson', isDone: true),
    Task(title: 'Call the dentist'),
    Task(title: 'Go to GYM', description: 'Push hard'),
    Task(title: 'Cook dinner'),
  ];

  void _toggleTask(Task task){
    setState(() {
      task.isDone = !task.isDone;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Tasks'),
      ),
      body: ListView(
        children: _tasks.map((task) {
          return ListTile(
            title: Text(
              task.title,
              style: TextStyle(
                decoration: task.isDone ? TextDecoration.lineThrough : null,
                color: task.isDone ? Colors.grey : null,
              ),
            ),
            subtitle: task.description != null ? Text(task.description!) : null,
            leading: Icon(
              task.isDone ? Icons.check_circle : Icons.circle_outlined,
              color: task.isDone ? Colors.green : null,
            ),
            onTap: () => _toggleTask(task),
          );
        }).toList(),
      ),
    );
  }
}