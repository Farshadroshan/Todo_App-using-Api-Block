// import 'dart:ffi';



import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_app_api_bloc/models/todo_model.dart';
import 'package:todo_app_api_bloc/services/api_service.dart';

part 'todo_event.dart';
part 'todo_state.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  // TodoBloc() : super(TodoInitial()) {
  //   on<TodoEvent>((event, emit) {
  //     // TODO: implement event handler
  //   });
  // }

  final ApiService apiService;

  TodoBloc(this.apiService) : super(TodoInitial()) {
    on<LoadTodos>(_onLoadTodos);
    on<AddTodo>(_onAddTodo);
    on<DeleteTodo>(_onDeleteTodo);
    on<UpdateTodo>(_onUpdateTodo);
    
  }

  Future<void> _onLoadTodos(LoadTodos event, Emitter<TodoState> emit) async {
    emit(TodoLoading());
    try {
      final todos = await apiService.fetchTodos();
      emit(TodoLoded(todos));
    } catch (e) {
      emit(TodoError(e.toString()));
    }
  }

  Future<void> _onAddTodo(AddTodo event, Emitter<TodoState> emit) async {
    await apiService.addTodo(event.todo);
    emit(TodoActionSuccess('Todo added successfully'));
    add(LoadTodos());
  }

  Future<void> _onDeleteTodo(DeleteTodo evenet, Emitter<TodoState> emit) async {
    await apiService.deleteTodo(evenet.id);
    emit(TodoActionSuccess('Todo Delete Successfully'));
    add(LoadTodos());
  }

  Future<void> _onUpdateTodo(UpdateTodo event, Emitter<TodoState> emit) async {
    await apiService.updateTodo(event.todo);
    emit(TodoActionSuccess('Todo Updated successfully'));
    add(LoadTodos());
  }
}
