import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_api_bloc/models/todo_model.dart';
import 'package:todo_app_api_bloc/todo_bloc/todo_bloc.dart';

class TodoDetailsScreen extends StatelessWidget {
  final TodoModel todo;
  const TodoDetailsScreen({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text(
          'View ToDo',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [TextButton(onPressed: () {
          markASCompleted(context, todo);
        }, child: Text('Complete'))],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SizedBox(
          width: double.infinity,
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    todo.title,
                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 20),
                  ),
                  SizedBox(height: 25),
                  Text(
                    todo.description,
                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

void markASCompleted(BuildContext context, TodoModel todo) {
  final updatedTodo = TodoModel(
    id: todo.id,
    title: todo.title,
    description: todo.description,
    isCompleted: true,
  );

  context.read<TodoBloc>().add(UpdateTodo(updatedTodo));

  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text('Todo marked as completed')));
  Navigator.pop(context);
}
