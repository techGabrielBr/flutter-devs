import '../entities/user.dart';
import '../entities/repo.dart';

abstract class GithubRepository {
  Future<User> getUser(String username);

  Future<List<Repo>> getRepos(
      String username, {
        required int page,
        required String sort,
      });
}