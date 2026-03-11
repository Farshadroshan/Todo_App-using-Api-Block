part of 'todo_bloc.dart';

sealed class TodoState extends Equatable {
  const TodoState();
  
  @override
  List<Object> get props => [];
}

final class TodoInitial extends TodoState {}

final class TodoLoading extends TodoState{}

final class TodoLoded extends TodoState{
  final List<TodoModel> todos;

  const TodoLoded(this.todos);

  @override
  List<Object> get props => [todos];
}

final class TodoError extends TodoState{
  final String message;

  const TodoError(this.message);

  @override
  List<Object> get props => [message];
}

final class TodoActionSuccess extends TodoState{
  final String message;

  const TodoActionSuccess(this.message);

  @override
  List<Object> get props =>[message];
}