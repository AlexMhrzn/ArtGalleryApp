import 'package:artgallery/pages/bottom_screen/gallery_components.dart';
import 'package:artgallery/pages/bottom_screen/gallery_data.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  List<GalleryArtwork> get _filteredArtworks {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return galleryArtworks;
    return galleryArtworks
        .where(
          (artwork) =>
              artwork.title.toLowerCase().contains(query) ||
              artwork.artist.toLowerCase().contains(query),
        )
        .toList();
  }

  void _search() {
    setState(() {
      _searchQuery = _searchController.text;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final artworks = _filteredArtworks;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      children: [
        const Text(
          'Welcome to AGMS Mobile',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'Browse gallery inventory, upcoming exhibitions, and featured artists.',
          style: TextStyle(fontSize: 13, color: galleryMuted, height: 1.4),
        ),
        const SizedBox(height: 18),
        GallerySearchField(controller: _searchController, onSearch: _search),
        const SizedBox(height: 20),
        const GallerySectionHeading('Available Artworks'),
        ...artworks
            .take(3)
            .map((artwork) => GalleryArtworkTile(artwork: artwork)),
        if (artworks.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Text(
              'No artworks found.',
              style: TextStyle(fontSize: 10, color: galleryMuted),
            ),
          ),
        const SizedBox(height: 20),
        const GallerySectionHeading('Upcoming Exhibitions'),
        ...galleryUpcomingExhibitions
            .take(2)
            .map(
              (exhibition) =>
                  GalleryExhibitionPreviewTile(exhibition: exhibition),
            ),
        const SizedBox(height: 14),
        const GallerySectionHeading('Featured Artists'),
        ...galleryArtists.map((artist) => GalleryArtistTile(artist: artist)),
      ],
    );
  }
}
