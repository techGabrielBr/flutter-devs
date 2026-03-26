import '../../domain/entities/user.dart';
import '../../domain/repositories/github_repository.dart';
import '../datasources/github_remote_datasource.dart';
import '../models/repo_model.dart';

class GithubRepositoryImpl implements GithubRepository {
  final GithubRemoteDatasource datasource;

  GithubRepositoryImpl(this.datasource);

  @override
  Future<User> getUser(String username) {
    return datasource.getUser(username);
  }

  @override
  Future<List<RepoModel>> getRepos(
      String username, {
        required int page,
        required String sort,
      }) async {
    return datasource.getRepos(username, page: page, sort: sort);
  }
}