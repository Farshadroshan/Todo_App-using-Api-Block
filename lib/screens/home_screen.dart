// import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app_api_bloc/cubit/search_ui_cubit.dart';
import 'package:todo_app_api_bloc/models/todo_model.dart';
import 'package:todo_app_api_bloc/screens/add_todo_screen.dart';
import 'package:todo_app_api_bloc/screens/todo_details_screen.dart';
import 'package:todo_app_api_bloc/search_bloc/search_bloc.dart';
import 'package:todo_app_api_bloc/todo_bloc/todo_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<TodoBloc, TodoState>(
      listener: (context, state) {
        if (state is TodoActionSuccess) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          // centerTitle: true,
          elevation: 6,
          title: BlocBuilder<SearchUiCubit, SearchUiState>(
            builder: (context, state) {
              if (state is SearchUiActive) {
                return TextField(
                  decoration: const InputDecoration(
                    hintText: 'Search...',
                    border: InputBorder.none,
                  ),
                  onChanged: (value) {
                    final todoState = context.read<TodoBloc>().state;

                    if (todoState is TodoLoded) {
                      context.read<SearchBloc>().add(
                        SearchTodoEvent(value, todoState.todos),
                      );
                    }
                  },
                );
              }
              return const Text(
                'Todo list',
                style: TextStyle(fontWeight: FontWeight.bold),
              );
            },
          ),
          actions: [
            BlocBuilder<SearchUiCubit, SearchUiState>(
              builder: (context, state) {
                final isSearching = state is SearchUiActive;
                return IconButton(
                  icon: Icon(isSearching ? Icons.close : Icons.search),

                  onPressed: () {
                    context.read<SearchUiCubit>().toggleSearch();

                    if (isSearching) {
                      context.read<SearchBloc>().add(ClearSearchEvent());
                    }
                  },
                );
              },
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          backgroundColor: Colors.purple[200],
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (ctx) => AddTodoScreen(isEdit: false)),
            );
          },
          label: const Row(
            children: [
              Icon(Icons.add),
              SizedBox(width: 5),
              Text(
                'Add Todo',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
        body: BlocBuilder<SearchBloc, SearchState>(
          builder: (context, searchState) {
           
            if (searchState is SearchResult) {
              if (searchState.todos.isEmpty) {
                return const Center(
                  child: Text(
                    "No search results found",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                );
              }

              return _buildTodoList(searchState.todos);
            }

            
            return BlocBuilder<TodoBloc, TodoState>(
              builder: (context, state) {
                if (state is TodoLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is TodoLoded) {
                  if (state.todos.isEmpty) {
                    return const Center(
                      child: Text(
                        'No Todos Yet',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  }

                  return _buildTodoList(state.todos);
                }

                return const Center(child: Text('Something went wrong'));
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildTodoList(List<TodoModel> todos) {
    return ListView.builder(
      itemCount: todos.length,
      itemBuilder: (context, index) {
        final todo = todos[index];

        return Padding(
          padding: const EdgeInsets.all(8),
          child: InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TodoDetailsScreen(todo: todo),
                ),
              );
            },
            child: Card(
              child: ListTile(
                title: Text(
                  todo.title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 17,
                  ),
                ),
                subtitle: Text(
                  todo.description,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                leading: CircleAvatar(
                  backgroundColor: Colors.purple,
                  child: Text(todo.id),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (todo.isCompleted)
                      const Icon(Icons.check_circle, color: Colors.green),

                    PopupMenuButton(
                      iconColor: Colors.purple[200],
                      onSelected: (value) {
                        if (value == 'edit') {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  AddTodoScreen(isEdit: true, todo: todo),
                            ),
                          );
                        } else if (value == 'delete') {
                          showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text('Confirm Delete'),
                              content: const Text(
                                'Are you sure you want to delete this todo?',
                              ),

                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Cancel'),
                                ),

                                TextButton(
                                  onPressed: () {
                                    context.read<TodoBloc>().add(
                                      DeleteTodo(todo.id),
                                    );
                                    Navigator.pop(context);
                                  },
                                  child: const Text('Delete'),
                                ),
                              ],
                            ),
                          );
                          // context.read<TodoBloc>().add(DeleteTodo(todo.id));
                        }
                      },
                      itemBuilder: (context) {
                        return [
                          if (!todo.isCompleted)
                            const PopupMenuItem(
                              value: 'edit',
                              child: Row(
                                children: [
                                  Icon(Icons.edit, size: 18),
                                  SizedBox(width: 5),
                                  Text('Edit'),
                                ],
                              ),
                            ),
                          const PopupMenuItem(
                            value: 'delete',
                            child: Row(
                              children: [
                                Icon(Icons.delete, size: 18),
                                SizedBox(width: 5),
                                Text('Delete'),
                              ],
                            ),
                          ),
                        ];
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
