part of 'search_bloc.dart';

sealed class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object> get props => [];
}

class ClearSearchEvent extends SearchEvent{}

class SearchTodoEvent extends SearchEvent{
  final String query;
  final List<TodoModel> todos;

  const SearchTodoEvent(this.query, this.todos);

  @override
  List<Object> get props => [query, todos];
}