import 'dart:convert';
import '../../../../core/network/http_client.dart';
import '../models/user_model.dart';
import '../models/repo_model.dart';

class GithubRemoteDatasource {
  final HttpClient client;

  GithubRemoteDatasource(this.client);

  Future<UserModel> getUser(String username) async {
    final response =
        await client.get('https://api.github.com/users/$username');

    if (response.statusCode != 200) {
      throw Exception('error_fetching_user');
    }

    final decoded = jsonDecode(response.body);
    return UserModel.fromJson(Map<String, dynamic>.from(decoded));
  }

  Future<List<RepoModel>> getRepos(
    String username, {
    required int page,
    required String sort,
  }) async {
    final response = await client.get(
      'https://api.github.com/users/$username/repos?page=$page&per_page=10&sort=$sort',
    );

    if (response.statusCode != 200) {
      throw Exception('error_fetching_repos');
    }

    final decoded = jsonDecode(response.body);
    final list = decoded as List;

    return list.map((e) => RepoModel.fromJson(e)).toList();
  }
}
