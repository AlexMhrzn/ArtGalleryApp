import 'package:artgallery/pages/bottom_screen/gallery_components.dart';
import 'package:artgallery/theme/theme_data.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(8, 14, 8, 16),
      children: [
        const Text(
          'Profile',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const CircleAvatar(
          radius: 28,
          backgroundColor: applicationAvatarBackgroundColor,
          child: Icon(
            Icons.person_outline,
            color: applicationPrimaryColor,
            size: 30,
          ),
        ),
        const SizedBox(height: 8),
        const Center(
          child: Text(
            'Gallery User',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 16),
        const _ProfileRow(icon: Icons.favorite_border, label: 'Saved artworks'),
        const _ProfileRow(icon: Icons.event_outlined, label: 'My exhibitions'),
        const _ProfileRow(icon: Icons.settings_outlined, label: 'Settings'),
      ],
    );
  }
}

class _ProfileRow extends StatelessWidget {
  const _ProfileRow({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      dense: true,
      leading: Icon(icon, size: 18, color: galleryBrown),
      title: Text(label, style: const TextStyle(fontSize: 11)),
      trailing: const Icon(Icons.chevron_right, size: 18, color: galleryMuted),
    );
  }
}
