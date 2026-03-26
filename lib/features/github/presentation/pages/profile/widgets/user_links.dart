import 'package:flutter/material.dart';
import 'package:search_devs/features/github/domain/entities/user.dart';

class UserLinks extends StatelessWidget {
  final User user;
  final bool isMobile;

  const UserLinks({super.key, required this.user, required this.isMobile});

  @override
  Widget build(BuildContext context) {
    final List<Widget> links = [
      if (user.company.isNotEmpty)
        _buildLinkItem(Icons.business, user.company),
      if (user.location.isNotEmpty)
        _buildLinkItem(Icons.location_on_outlined, user.location),
      if (user.email.isNotEmpty)
        _buildLinkItem(Icons.email_outlined, user.email),
      if (user.blog.isNotEmpty)
        _buildLinkItem(Icons.link, user.blog),
      if (user.twitter.isNotEmpty)
        _buildLinkItem(Icons.flutter_dash, '@${user.twitter}'),
    ];

    if(isMobile){
      return Row(spacing: 16, children: links
          .map((e) => Padding(padding: const EdgeInsets.only(bottom: 12), child: e),
      ).toList());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: links
          .map((e) => Padding(padding: const EdgeInsets.only(bottom: 12), child: e),
      ).toList()
    );
  }

  Widget _buildLinkItem(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: Colors.grey),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(fontSize: 13, color: Colors.grey),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
