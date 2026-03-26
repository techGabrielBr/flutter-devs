import '../../domain/entities/user.dart';

class UserModel extends User {
  UserModel({
    required super.login,
    required super.name,
    required super.avatar,
    required super.bio,
    required super.blog,
    required super.twitter,
    required super.followers,
    required super.following,
    required super.company,
    required super.location,
    required super.email,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      login: json['login'] ?? '',
      name: json['name'] ?? '',
      avatar: json['avatar_url'] ?? '',
      bio: json['bio'] ?? '',
      blog: json['blog'] ?? '',
      twitter: json['twitter_username'] ?? '',
      followers: json['followers'] ?? 0,
      following: json['following'] ?? 0,
      company: json['company'] ?? '',
      location: json['location'] ?? '',
      email: json['email'] ?? '',
    );
  }
}