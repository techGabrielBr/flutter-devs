import 'package:flutter/material.dart';
import 'package:search_devs/features/github/domain/entities/user.dart';
import 'package:search_devs/features/github/presentation/pages/profile/widgets/user_links.dart';

class ProfileHeaderMobile extends StatelessWidget {
  final User user;

  const ProfileHeaderMobile({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF6F0FF),
      padding: const EdgeInsets.fromLTRB(24, 48, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 35,
                backgroundImage: NetworkImage(user.avatar),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.name.isEmpty ? 'Nome não informado' : user.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                    Text('@${user.login}', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.people_outline, size: 18, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    '${user.followers} seguidores',
                    style: const TextStyle(fontSize: 13),
                  ),
                  const SizedBox(width: 16),
                  const Icon(Icons.favorite_border, size: 18, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    '${user.following} seguindo',
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              UserLinks(user: user, isMobile: true)
            ],
          ),
          const SizedBox(height: 16),
          Text(user.bio.isEmpty ? 'Descrição não informada' : user.bio, style: TextStyle(fontSize: 14, color: Colors.grey.shade800, height: 1.4)),
        ],
      ),
    );
  }
}