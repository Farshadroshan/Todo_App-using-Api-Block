import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_api_bloc/models/todo_model.dart';
import 'package:todo_app_api_bloc/todo_bloc/todo_bloc.dart';

class AddTodoScreen extends StatelessWidget {
  final bool isEdit;
  final TodoModel? todo;
  const AddTodoScreen({super.key, required this.isEdit, this.todo});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    TextEditingController titleController = TextEditingController(
      text: todo?.title ?? '',
    );
    TextEditingController descriptionController = TextEditingController(
      text: todo?.description ?? '',
    );
    return 
    
      Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: isEdit ? Text('edit') : Text('Add Todo'),
          elevation: 6,
        ),
        body: Padding(
          padding: const EdgeInsetsGeometry.all(15),
          child: Form(
            key: formKey,
            child: ListView(
              children: [
                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a title';
                    } else {
                      return null;
                    }
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: titleController,
                  decoration: const InputDecoration(
                    hintText: 'Enter title',
                    hintStyle: TextStyle(fontWeight: FontWeight.w400),
                  ),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a description';
                    } else {
                      return null;
                    }
                  },
                  autovalidateMode: AutovalidateMode.onUserInteraction,
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    hintText: 'Enter description',
                    hintStyle: TextStyle(fontWeight: FontWeight.w400),
                  ),
                  keyboardType: TextInputType.multiline,
                  minLines: 5,
                  maxLines: 8,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 20,
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      if (isEdit) {
                        onUpdateTodoButtonClicked(
                          titleController,
                          descriptionController,
                          context,
                          todo!,
                        );
                        Navigator.pop(context);
                      } else {
                        onAddTodoButtonClicked(
                          titleController,
                          descriptionController,
                          context,
                        );
                        Navigator.pop(context);
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsetsGeometry.all(15),
                      child: Text(
                        'Submit',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w500,
                          color: Colors.purple[200],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    // );
  }
}

Future<void> onUpdateTodoButtonClicked(
  TextEditingController titleController,
  TextEditingController descriptionController,
  BuildContext context,
  TodoModel oldTodo,
) async {
  final title = titleController.text.trim();
  final description = descriptionController.text.trim();

  if (title.isEmpty || description.isEmpty) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Please fill all fields')));
    return;
  }

  

  final updatedTodo = TodoModel(
    id: oldTodo.id,
    title: title,
    description: description,
    isCompleted: oldTodo.isCompleted,
  );

  context.read<TodoBloc>().add(UpdateTodo(updatedTodo));
}

Future<void> onAddTodoButtonClicked(
  TextEditingController titleController,
  TextEditingController descriptionController,
  BuildContext context,
) async {
  final title = titleController.text.trim();
  final description = descriptionController.text.trim();

  if (title.isEmpty || description.isEmpty) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Please fill all fields')));
    return;
  }

  final newTodo = TodoModel(
    id: '',
    title: title,
    description: description,
    isCompleted: false,
  );

  context.read<TodoBloc>().add(AddTodo(newTodo));
}
