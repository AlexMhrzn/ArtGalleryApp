import 'package:artgallery/pages/bottom_screen/gallery_components.dart';
import 'package:artgallery/pages/bottom_screen/gallery_data.dart';
import 'package:artgallery/theme/theme_data.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      children: [
        const Text(
          'Profile',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        const CircleAvatar(
          radius: 36,
          backgroundColor: applicationAvatarBackgroundColor,
          child: Icon(
            Icons.person_outline,
            color: applicationPrimaryColor,
            size: 38,
          ),
        ),
        const SizedBox(height: 10),
        Center(
          child: Text(
            galleryProfile.name,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 4),
        Center(
          child: Text(
            galleryProfile.email,
            style: const TextStyle(fontSize: 12, color: galleryMuted),
          ),
        ),
        const SizedBox(height: 4),
        Center(
          child: Text(
            galleryProfile.role,
            style: const TextStyle(
              fontSize: 12,
              color: applicationPrimaryColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: _ProfileStat(
                label: 'Saved artworks',
                value: '${galleryProfile.savedArtworkCount}',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _ProfileStat(
                label: 'Upcoming visits',
                value: '${galleryProfile.upcomingVisitCount}',
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        const _ProfileRow(icon: Icons.favorite_border, label: 'Saved artworks'),
        const _ProfileRow(icon: Icons.event_outlined, label: 'My exhibitions'),
        const _ProfileRow(icon: Icons.settings_outlined, label: 'Settings'),
      ],
    );
  }
}

class _ProfileStat extends StatelessWidget {
  const _ProfileStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: applicationAvatarBackgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: applicationPrimaryColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 11, color: galleryMuted),
          ),
        ],
      ),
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
      leading: Icon(icon, size: 22, color: galleryBrown),
      title: Text(label, style: const TextStyle(fontSize: 14)),
      trailing: const Icon(Icons.chevron_right, size: 22, color: galleryMuted),
    );
  }
}
