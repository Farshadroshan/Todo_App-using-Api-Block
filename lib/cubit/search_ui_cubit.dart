import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'search_ui_state.dart';

class SearchUiCubit extends Cubit<SearchUiState> {
  SearchUiCubit() : super(SearchUiInitial());

  void openSearch(){
    emit(SearchUiActive());
  }

  void closeSearch(){
    emit(SearchUiInitial());
  }

  void toggleSearch(){
    if(state is SearchUiActive){
      emit(SearchUiInitial());
    }else{
      emit(SearchUiActive());
    }
  }
}

