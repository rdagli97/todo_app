import 'package:flutter/material.dart';
import 'package:todo_app/widgets/task_tile.dart';
import '../models/task.dart';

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

  void _toggleTask(Task task) {
    setState(() {
      task.isDone = !task.isDone;
    });
  }

  void _deleteTask(Task task) {
    setState(() {
      _tasks.remove(task);
    });
  }

  void _showAddTaskDialog() {
    final TextEditingController titleController = TextEditingController();
    final TextEditingController descriptionController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('New Task'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                autofocus: true,
                decoration: const InputDecoration(hintText: 'Enter task title'),
              ),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(hintText: 'Optional'),
              ),
            ],
          ),
          /* */
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final String title = titleController.text.trim();
                final String description = descriptionController.text.trim();
                if (title.isNotEmpty) {
                  setState(() {
                    _tasks.add(
                      Task(
                        title: title,
                        description: description.isNotEmpty
                            ? description
                            : null,
                      ),
                    );
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Tasks')),
      body: ListView(
        children: _tasks.map((task) {
          return TaskTile(
            task: task,
            onToggle: () => _toggleTask(task),
            onDelete: () => _deleteTask(task),
          );
        }).toList(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
