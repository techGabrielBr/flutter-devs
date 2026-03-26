import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/github_repository.dart';

abstract class ProfileEvent {}

class LoadProfile extends ProfileEvent {
  final String username;
  LoadProfile(this.username);
}

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final User user;
  ProfileLoaded(this.user);
}

class ProfileError extends ProfileState {}

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GithubRepository repository;

  ProfileBloc(this.repository) : super(ProfileInitial()) {
    on<LoadProfile>((event, emit) async {
      emit(ProfileLoading());
      try {
        final user = await repository.getUser(event.username);
        emit(ProfileLoaded(user));
      } catch (_) {
        emit(ProfileError());
      }
    });
  }
}