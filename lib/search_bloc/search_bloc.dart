
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:todo_app_api_bloc/models/todo_model.dart';

part 'search_event.dart';
part 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  SearchBloc() : super(SearchInitial()) {

    on<SearchTodoEvent>((event, emit) async {

      
      await Future.delayed(const Duration(milliseconds: 400));

      
      if (emit.isDone) return;

      final query = event.query.toLowerCase();

      if (query.isEmpty) {
        emit(SearchResult(event.todos));
        return;
      }

      final filtered = event.todos.where((todo) {
        return todo.title.toLowerCase().contains(query) ||
               todo.description.toLowerCase().contains(query);
      }).toList();

      emit(SearchResult(filtered));

    });

    on<ClearSearchEvent>((event, emit) {
      emit(SearchInitial());
    },);

  }
}