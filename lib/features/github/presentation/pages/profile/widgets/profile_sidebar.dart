import 'package:flutter/material.dart';
import 'package:search_devs/features/github/domain/entities/user.dart';
import 'package:search_devs/features/github/presentation/pages/profile/widgets/user_links.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileSidebar extends StatelessWidget {
  final User user;

  const ProfileSidebar({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.network(user.avatar, width: 80, height: 80, fit: BoxFit.cover),
        ),
        const SizedBox(height: 16),
        Text(user.name.isEmpty ? 'Nome não informado' : user.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        Text('@${user.login}', style: TextStyle(fontSize: 14, color: Colors.grey.shade600)),
        const SizedBox(height: 16),
        Text(user.bio.isEmpty ? 'Descrição não informada' : user.bio, style: TextStyle(fontSize: 14, color: Colors.grey.shade800, height: 1.4)),        const SizedBox(height: 24),
        _buildStatItem(Icons.people_outline, '${user.followers} seguidores'),
        const SizedBox(height: 8),
        _buildStatItem(Icons.favorite_border, '${user.following} seguindo'),
        const SizedBox(height: 24),
        UserLinks(user: user, isMobile: false),
        const SizedBox(height: 32),
        if (user.email.isNotEmpty)
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: () => _launchUrl('mailto:${user.email}'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF8B24D7),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Contato',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildStatItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontSize: 13)),
      ],
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url.startsWith('http') ? url : 'https://$url');
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }
}