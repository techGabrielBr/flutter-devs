import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/storage/local_storage.dart';
import '../../domain/repositories/github_repository.dart';

abstract class SearchEvent {}

class SearchUser extends SearchEvent {
  final String username;
  SearchUser(this.username);
}

class AddToHistory extends SearchEvent {
  final String username;
  AddToHistory(this.username);
}

class ResetSearch extends SearchEvent {}

abstract class SearchState {}

class SearchInitial extends SearchState {}

class SearchLoading extends SearchState {}

class SearchSuccess extends SearchState {
  final String username;
  SearchSuccess(this.username);
}

class SearchError extends SearchState {}

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final GithubRepository repository;
  final LocalStorage storage;

  SearchBloc(this.repository, this.storage) : super(SearchInitial()) {
    on<SearchUser>((event, emit) async {
      emit(SearchLoading());
      try {
        await repository.getUser(event.username);
        await storage.saveSearch(event.username);
        emit(SearchSuccess(event.username));
      } catch (e) {
        emit(SearchError());
      }
    });

    on<AddToHistory>((event, emit) async {
      try {
        await storage.saveSearch(event.username);
      } catch (_) {}
    });

    on<ResetSearch>((event, emit) => emit(SearchInitial()));
  }
}