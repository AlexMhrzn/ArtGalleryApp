class GalleryArtwork {
  const GalleryArtwork({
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

class GalleryExhibition {
  const GalleryExhibition({
    required this.title,
    required this.dates,
    required this.location,
    required this.description,
  });

  final String title;
  final String dates;
  final String location;
  final String description;
}

class GalleryArtist {
  const GalleryArtist({required this.name, required this.specialty});

  final String name;
  final String specialty;
}

const galleryArtworks = [
  GalleryArtwork(
    title: 'Earthy Textures',
    artist: 'Priya Sharma',
    price: 'Rs. 82,500',
    hasImage: true,
  ),
  GalleryArtwork(
    title: 'Serenade in Clay',
    artist: 'Rix Prajapati',
    price: 'Rs. 50,500',
  ),
  GalleryArtwork(
    title: 'Quiet Horizon',
    artist: 'Elena Rostova',
    price: 'Rs. 64,000',
    hasImage: true,
  ),
];

const galleryUpcomingExhibitions = [
  GalleryExhibition(
    title: 'Modern Canvas 2025',
    dates: 'Nov 15 – Nov 30, 2025',
    location: 'Main Gallery, Room 102',
    description: 'Open showcase of graduating student works in oil, acrylic, and sculpture.',
  ),
  GalleryExhibition(
    title: 'Earth & Clay',
    dates: 'Dec 05 – Dec 20, 2025',
    location: 'West Wing Gallery',
    description: 'Curated collection of mineral and clay artworks by regional independent artists.',
  ),
  GalleryExhibition(
    title: 'Light & Shadow Studies',
    dates: 'Jan 10 – Jan 25, 2026',
    location: 'North Atrium',
    description: 'Monochrome photography and charcoal studies exploring architectural contrast.',
  ),
];

const galleryPastExhibitions = [
  GalleryExhibition(
    title: 'Between Light & Form',
    dates: 'Sep 04 – Sep 18, 2025',
    location: 'South Gallery',
    description:
        'A collection of contemporary works exploring shape, color, and light.',
  ),
];

const galleryArtists = [
  GalleryArtist(name: 'Rix Prajapati', specialty: 'Sculptor'),
  GalleryArtist(name: 'Elena Rostova', specialty: 'Printmaker'),
];
