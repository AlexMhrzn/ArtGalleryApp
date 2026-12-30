import 'package:flutter/material.dart';

const _brown = Color(0xFF4A2B0B);
const _muted = Color(0xFF817568);
const _line = Color(0xFFECE8E4);

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedTab = 0;
  final _searchController = TextEditingController();
  String _searchQuery = '';

  static const _artworks = [
    _Artwork(
      title: 'Earthy Textures',
      artist: 'Priya Sharma',
      price: 'Rs. 82,500',
      hasImage: true,
    ),
    _Artwork(
      title: 'Serenade in Clay',
      artist: 'Rix Prajapati',
      price: 'Rs. 50,500',
    ),
    _Artwork(
      title: 'Quiet Horizon',
      artist: 'Elena Rostova',
      price: 'Rs. 64,000',
      hasImage: true,
    ),
  ];

  static const _exhibitions = [
    _Exhibition(
      title: 'Modern Canvas 2025',
      location: 'Hall B',
      dates: 'Oct 24 - Nov 05',
    ),
    _Exhibition(
      title: 'Form & Silhouette',
      location: 'Rotunda',
      dates: 'Nov 12 - Dec 02',
    ),
  ];

  static const _artists = [
    _Artist(name: 'Rix Prajapati', specialty: 'Sculptor'),
    _Artist(name: 'Elena Rostova', specialty: 'Printmaker'),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_Artwork> get _filteredArtworks {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _artworks;
    return _artworks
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 42,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
        titleSpacing: 8,
        title: const Text(
          'AGMS Mobile',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () => setState(() => _selectedTab = 3),
            style: TextButton.styleFrom(
              foregroundColor: _muted,
              textStyle: const TextStyle(fontSize: 10),
            ),
            child: const Text('User'),
          ),
          const SizedBox(width: 2),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, color: _line),
        ),
      ),
      body: IndexedStack(
        index: _selectedTab,
        children: [
          _buildHome(),
          _buildExplore(),
          _buildExhibitions(),
          _buildProfile(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedTab,
        onTap: (index) => setState(() => _selectedTab = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: _brown,
        unselectedItemColor: _muted,
        selectedFontSize: 9,
        unselectedFontSize: 9,
        iconSize: 17,
        elevation: 4,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Explore'),
          BottomNavigationBarItem(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Exhibitions',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildHome() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(8, 14, 8, 16),
      children: [
        const Text(
          'Welcome to AGMS Mobile',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'Browse gallery inventory, upcoming exhibitions, and featured artists.',
          style: TextStyle(fontSize: 10, color: _muted, height: 1.4),
        ),
        const SizedBox(height: 14),
        _buildSearchField(),
        const SizedBox(height: 14),
        const _SectionHeading('Available Artworks'),
        ..._filteredArtworks
            .take(2)
            .map((artwork) => _ArtworkTile(artwork: artwork)),
        if (_filteredArtworks.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Text(
              'No artworks found.',
              style: TextStyle(fontSize: 10, color: _muted),
            ),
          ),
        const SizedBox(height: 14),
        const _SectionHeading('Upcoming Exhibitions'),
        ..._exhibitions.map(
          (exhibition) => _ExhibitionTile(exhibition: exhibition),
        ),
        const SizedBox(height: 14),
        const _SectionHeading('Featured Artists'),
        ..._artists.map((artist) => _ArtistTile(artist: artist)),
      ],
    );
  }

  Widget _buildSearchField() {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 30,
            child: TextField(
              controller: _searchController,
              onSubmitted: (_) => _search(),
              style: const TextStyle(fontSize: 10),
              decoration: InputDecoration(
                hintText: 'Search artworks...',
                hintStyle: const TextStyle(fontSize: 10, color: _muted),
                filled: true,
                fillColor: const Color(0xFFFCFAF9),
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: _line),
                  borderRadius: BorderRadius.circular(4),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: _brown),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        SizedBox(
          height: 30,
          child: ElevatedButton(
            onPressed: _search,
            style: ElevatedButton.styleFrom(
              backgroundColor: _brown,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              minimumSize: Size.zero,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              textStyle: const TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w600,
              ),
            ),
            child: const Text('Search'),
          ),
        ),
      ],
    );
  }

  Widget _buildExplore() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(8, 14, 8, 16),
      children: [
        const Text(
          'Explore Artworks',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'Discover pieces from our gallery collection.',
          style: TextStyle(fontSize: 10, color: _muted),
        ),
        const SizedBox(height: 14),
        _buildSearchField(),
        const SizedBox(height: 10),
        ..._filteredArtworks.map((artwork) => _ArtworkTile(artwork: artwork)),
        if (_filteredArtworks.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 14),
            child: Text(
              'No artworks found.',
              style: TextStyle(fontSize: 10, color: _muted),
            ),
          ),
      ],
    );
  }

  Widget _buildExhibitions() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(8, 14, 8, 16),
      children: [
        const Text(
          'Exhibitions',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'See what is coming up at the gallery.',
          style: TextStyle(fontSize: 10, color: _muted),
        ),
        const SizedBox(height: 14),
        ..._exhibitions.map(
          (exhibition) => _ExhibitionTile(exhibition: exhibition),
        ),
      ],
    );
  }

  Widget _buildProfile() {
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
          backgroundColor: Color(0xFFF5F0EB),
          child: Icon(Icons.person_outline, color: _brown, size: 30),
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

class _SectionHeading extends StatelessWidget {
  const _SectionHeading(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          const Divider(height: 1, color: _line),
        ],
      ),
    );
  }
}

class _ArtworkTile extends StatelessWidget {
  const _ArtworkTile({required this.artwork});

  final _Artwork artwork;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(artwork.title),
          content: Text('${artwork.artist}\n${artwork.price}'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      ),
      child: Container(
        constraints: const BoxConstraints(minHeight: 49),
        padding: const EdgeInsets.symmetric(vertical: 6),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: _line)),
        ),
        child: Row(
          children: [
            _ArtworkThumbnail(hasImage: artwork.hasImage),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    artwork.title,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    artwork.artist,
                    style: const TextStyle(fontSize: 9, color: _muted),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  artwork.price,
                  style: const TextStyle(fontSize: 9, color: _brown),
                ),
                const SizedBox(height: 3),
                const Text(
                  'View',
                  style: TextStyle(fontSize: 9, color: _muted),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ArtworkThumbnail extends StatelessWidget {
  const _ArtworkThumbnail({required this.hasImage});

  final bool hasImage;

  @override
  Widget build(BuildContext context) {
    if (!hasImage) {
      return Container(
        width: 33,
        height: 33,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F3F1),
          borderRadius: BorderRadius.circular(3),
        ),
        child: const Text(
          'No image',
          style: TextStyle(fontSize: 7, color: _muted),
        ),
      );
    }

    return Container(
      width: 33,
      height: 33,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFE9E2D9),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: const Color(0xFFB6A48F)),
          color: const Color(0xFFF8F4ED),
        ),
        child: const Icon(
          Icons.landscape_outlined,
          size: 19,
          color: Color(0xFF947B5B),
        ),
      ),
    );
  }
}

class _ExhibitionTile extends StatelessWidget {
  const _ExhibitionTile({required this.exhibition});

  final _Exhibition exhibition;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 42),
      padding: const EdgeInsets.symmetric(vertical: 7),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: _line)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exhibition.title, style: const TextStyle(fontSize: 10)),
                const SizedBox(height: 2),
                Text(
                  exhibition.location,
                  style: const TextStyle(fontSize: 9, color: _muted),
                ),
              ],
            ),
          ),
          Text(
            exhibition.dates,
            style: const TextStyle(fontSize: 9, color: _muted),
          ),
        ],
      ),
    );
  }
}

class _ArtistTile extends StatelessWidget {
  const _ArtistTile({required this.artist});

  final _Artist artist;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 30),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: _line)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(artist.name, style: const TextStyle(fontSize: 10)),
          ),
          Text(
            artist.specialty,
            style: const TextStyle(fontSize: 9, color: _muted),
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
      dense: true,
      leading: Icon(icon, size: 18, color: _brown),
      title: Text(label, style: const TextStyle(fontSize: 11)),
      trailing: const Icon(Icons.chevron_right, size: 18, color: _muted),
    );
  }
}

class _Artwork {
  const _Artwork({
    required this.title,
    required this.artist,
    required this.price,
    this.hasImage = false,
  });

  final String title;
  final String artist;
  final String price;
  final bool hasImage;
}

class _Exhibition {
  const _Exhibition({
    required this.title,
    required this.location,
    required this.dates,
  });

  final String title;
  final String location;
  final String dates;
}

class _Artist {
  const _Artist({required this.name, required this.specialty});

  final String name;
  final String specialty;
}
