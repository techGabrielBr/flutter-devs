import '../../domain/entities/repo.dart';

class RepoModel extends Repo {
  RepoModel({
    required super.name,
    required super.description,
    required super.stars,
    required super.updatedAt,
    required super.htmlUrl,
  });

  factory RepoModel.fromJson(Map<String, dynamic> json) {
    return RepoModel(
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      stars: json['stargazers_count'] ?? 0,
      updatedAt: json['updated_at'] ?? '',
      htmlUrl: json['html_url'] ?? '',
    );
  }
}