part of 'search_ui_cubit.dart';

sealed class SearchUiState extends Equatable {
  const SearchUiState();

  @override
  List<Object> get props => [];
}

final class SearchUiInitial extends SearchUiState {}

final class SearchUiActive extends SearchUiState{}