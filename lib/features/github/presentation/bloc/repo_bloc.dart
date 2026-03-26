import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/repo.dart';
import '../../domain/repositories/github_repository.dart';

abstract class ReposEvent {}

class LoadRepos extends ReposEvent {
  final String username;
  LoadRepos(this.username);
}

class LoadMoreRepos extends ReposEvent {}

class ChangeSort extends ReposEvent {
  final String sort;
  ChangeSort(this.sort);
}

class ReposState {
  final List<Repo> repos;
  final bool loading;

  ReposState({
    required this.repos,
    required this.loading,
  });
}

class ReposBloc extends Bloc<ReposEvent, ReposState> {
  final GithubRepository repository;

  int page = 1;
  String sort = 'updated';
  String username = '';
  bool hasReachedEnd = false;
  bool isFetching = false;

  ReposBloc(this.repository)
      : super(ReposState(repos: [], loading: false)) {

    on<LoadRepos>((event, emit) async {
      username = event.username;
      page = 1;
      hasReachedEnd = false;

      isFetching = false;

      emit(ReposState(repos: [], loading: true));

      try {
        final repos = await repository.getRepos(
          username,
          page: page,
          sort: sort,
        );

        hasReachedEnd = repos.isEmpty;

        emit(ReposState(repos: repos, loading: false));
      } catch (_) {
        emit(ReposState(repos: [], loading: false));
      }
    });

    on<LoadMoreRepos>((event, emit) async {
      if (username.isEmpty || hasReachedEnd || isFetching) return;

      isFetching = true;

      final nextPage = page + 1;

      try {
        final more = await repository.getRepos(
          username,
          page: nextPage,
          sort: sort,
        );

        if (more.isEmpty) {
          hasReachedEnd = true;
        } else {
          page = nextPage;
        }

        emit(
          ReposState(
            repos: [...state.repos, ...more],
            loading: false,
          ),
        );
      } catch (_) {
        emit(ReposState(repos: state.repos, loading: false));
      }

      isFetching = false;
    });

    on<ChangeSort>((event, emit) async {
      if (sort == event.sort) return;

      sort = event.sort;
      add(LoadRepos(username));
    });
  }
}