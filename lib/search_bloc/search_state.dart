part of 'search_bloc.dart';

sealed class SearchState extends Equatable {
  const SearchState();
  
  @override
  List<Object> get props => [];
}

final class SearchInitial extends SearchState {}


class SearchResult extends SearchState{
  final List<TodoModel> todos;

  const SearchResult(this.todos);

  @override
  List<Object> get props => [todos];
}

