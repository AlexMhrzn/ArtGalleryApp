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

class GalleryProfile {
  const GalleryProfile({
    required this.name,
    required this.email,
    required this.role,
    required this.savedArtworkCount,
    required this.upcomingVisitCount,
  });

  final String name;
  final String email;
  final String role;
  final int savedArtworkCount;
  final int upcomingVisitCount;
}

const galleryProfile = GalleryProfile(
  name: 'Alex Maharjan',
  email: 'alex.maharjan@example.com',
  role: 'Collector',
  savedArtworkCount: 3,
  upcomingVisitCount: 2,
);

const galleryArtworks = [
  GalleryArtwork(
    title: 'Earthy Textures',
    artist: 'Ram Shrestha',
    price: 'NPR 82,500',
    hasImage: true,
  ),
  GalleryArtwork(
    title: 'Serenade in Clay',
    artist: 'Hari Prajapati',
    price: 'NPR 50,500',
  ),
  GalleryArtwork(
    title: 'Quiet Horizon',
    artist: 'Sita Sharma',
    price: 'NPR 64,000',
    hasImage: true,
  ),
  GalleryArtwork(
    title: 'Monsoon Reflections',
    artist: 'Gita Thapa',
    price: 'NPR 74,000',
    hasImage: true,
  ),
  GalleryArtwork(
    title: 'Threads of Memory',
    artist: 'Bikash Joshi',
    price: 'NPR 58,000',
  ),
  GalleryArtwork(
    title: 'Blue Courtyard',
    artist: 'Maya Maharjan',
    price: 'NPR 91,500',
    hasImage: true,
  ),
  GalleryArtwork(
    title: 'Paper Garden',
    artist: 'Suman Adhikari',
    price: 'NPR 42,000',
  ),
  GalleryArtwork(
    title: 'Patan at Dusk',
    artist: 'Nisha Karki',
    price: 'NPR 65,000',
    hasImage: true,
  ),
];

const galleryUpcomingExhibitions = [
  GalleryExhibition(
    title: 'Modern Canvas 2027',
    dates: 'Feb 15 – Feb 28, 2027',
    location: 'Main Gallery, Room 102',
    description: 'Open showcase of graduating student works in oil, acrylic, and sculpture.',
  ),
  GalleryExhibition(
    title: 'Earth & Clay',
    dates: 'Mar 05 – Mar 20, 2027',
    location: 'West Wing Gallery',
    description: 'Curated collection of mineral and clay artworks by regional independent artists.',
  ),
  GalleryExhibition(
    title: 'Light & Shadow Studies',
    dates: 'Apr 10 – Apr 25, 2027',
    location: 'North Atrium',
    description: 'Monochrome photography and charcoal studies exploring architectural contrast.',
  ),
  GalleryExhibition(
    title: 'Living Color',
    dates: 'May 10 – May 24, 2027',
    location: 'East Gallery',
    description: 'A bright collection of paintings and mixed-media work inspired by everyday life.',
  ),
  GalleryExhibition(
    title: 'Patan Atelier Week',
    dates: 'Jun 04 – Jun 18, 2027',
    location: 'Patan Studio Hall',
    description: 'Meet local artists and explore new work across printmaking, ceramics, and textiles.',
  ),
];

const galleryPastExhibitions = [
  GalleryExhibition(
    title: 'Between Light & Form',
    dates: 'Sep 04 – Sep 18, 2026',
    location: 'South Gallery',
    description:
        'A collection of contemporary works exploring shape, color, and light.',
  ),
  GalleryExhibition(
    title: 'Sketches of the Valley',
    dates: 'May 02 – May 16, 2026',
    location: 'Studio Gallery',
    description: 'Sketches and studies capturing the architecture and daily life of the valley.',
  ),
  GalleryExhibition(
    title: 'Winter Salon',
    dates: 'Jan 12 – Jan 26, 2026',
    location: 'Main Gallery',
    description:
        'A winter group exhibition featuring emerging painters and sculptors.',
  ),
];

const galleryArtists = [
  GalleryArtist(name: 'Ram Shrestha', specialty: 'Painter'),
  GalleryArtist(name: 'Hari Prajapati', specialty: 'Sculptor'),
  GalleryArtist(name: 'Sita Sharma', specialty: 'Printmaker'),
  GalleryArtist(name: 'Gita Thapa', specialty: 'Mixed-media artist'),
  GalleryArtist(name: 'Maya Maharjan', specialty: 'Photographer'),
  GalleryArtist(name: 'Suman Adhikari', specialty: 'Illustrator'),
  GalleryArtist(name: 'Nisha Karki', specialty: 'Textile artist'),
];
