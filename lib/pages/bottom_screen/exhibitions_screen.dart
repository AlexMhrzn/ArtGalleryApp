import 'package:artgallery/pages/bottom_screen/gallery_components.dart';
import 'package:artgallery/pages/bottom_screen/gallery_data.dart';
import 'package:flutter/material.dart';

class ExhibitionsScreen extends StatefulWidget {
  const ExhibitionsScreen({super.key});

  @override
  State<ExhibitionsScreen> createState() => _ExhibitionsScreenState();
}

class _ExhibitionsScreenState extends State<ExhibitionsScreen> {
  bool _showPastExhibitions = false;
  final Set<String> _rsvpedExhibitions = {};

  Widget _filter(String label, {required bool showPast}) {
    final isSelected = _showPastExhibitions == showPast;
    return GestureDetector(
      onTap: () => setState(() => _showPastExhibitions = showPast),
      child: Container(
        padding: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isSelected ? galleryBrown : Colors.transparent,
              width: 1.5,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: isSelected ? galleryBrown : Colors.black87,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final exhibitions = _showPastExhibitions
        ? galleryPastExhibitions
        : galleryUpcomingExhibitions;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        Row(
          children: [
            const Expanded(
              child: Text(
                'Exhibitions',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            _filter('Upcoming', showPast: false),
            const SizedBox(width: 12),
            _filter('Past', showPast: true),
          ],
        ),
        const SizedBox(height: 16),
        ...exhibitions.map(
          (exhibition) => GalleryExhibitionCard(
            exhibition: exhibition,
            isRsvped: _rsvpedExhibitions.contains(exhibition.title),
            onRsvp: () {
              setState(() {
                _rsvpedExhibitions.add(exhibition.title);
              });
            },
          ),
        ),
      ],
    );
  }
}
