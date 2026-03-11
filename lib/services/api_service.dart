import 'dart:convert';

import 'package:todo_app_api_bloc/models/todo_model.dart';

import 'package:http/http.dart'as http;
class ApiService {
  final String baseUrl = 'https://6996a3e17d1786436574dbda.mockapi.io/todos';

  Future<List<TodoModel>> fetchTodos()async{
    final response = await http.get(Uri.parse(baseUrl));
    if(response.statusCode == 200){
      final List data = json.decode(response.body);
      return data.map((e) => TodoModel.fromJson(e)).toList();
    }else{
      throw Exception('Faild to load todos');
    }
  }

  Future<void>addTodo(TodoModel todo) async{
    await http.post(Uri.parse('$baseUrl/${todo.id}'),
    headers: {'Content-Type': 'application/json'},
    body: json.encode(todo.toJson()),
    );
  }

  Future<void> updateTodo(TodoModel todo)async{
    await http.put(Uri.parse('$baseUrl/${todo.id}'),
    headers: {'Content-Type': 'application/json'},
    body: json.encode(todo.toJson()),
    );
  }

  Future<void> deleteTodo(String id)async{
    await http.delete(Uri.parse('$baseUrl/$id'));
  }
}