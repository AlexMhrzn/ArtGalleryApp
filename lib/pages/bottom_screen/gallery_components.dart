import 'package:artgallery/pages/bottom_screen/gallery_data.dart';
import 'package:flutter/material.dart';

const galleryBrown = Color(0xFF4A2B0B);
const galleryMuted = Color(0xFF817568);
const galleryLine = Color(0xFFECE8E4);

class GallerySearchField extends StatelessWidget {
  const GallerySearchField({
    required this.controller,
    required this.onSearch,
    super.key,
  });

  final TextEditingController controller;
  final VoidCallback onSearch;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 30,
            child: TextField(
              controller: controller,
              onSubmitted: (_) => onSearch(),
              style: const TextStyle(fontSize: 10),
              decoration: InputDecoration(
                hintText: 'Search artworks...',
                hintStyle: const TextStyle(fontSize: 10, color: galleryMuted),
                filled: true,
                fillColor: const Color(0xFFFCFAF9),
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: galleryLine),
                  borderRadius: BorderRadius.circular(4),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: galleryBrown),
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
            onPressed: onSearch,
            style: ElevatedButton.styleFrom(
              backgroundColor: galleryBrown,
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
}

class GallerySectionHeading extends StatelessWidget {
  const GallerySectionHeading(this.title, {super.key});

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
          const Divider(height: 1, color: galleryLine),
        ],
      ),
    );
  }
}

class GalleryArtworkTile extends StatelessWidget {
  const GalleryArtworkTile({required this.artwork, super.key});

  final GalleryArtwork artwork;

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
          border: Border(bottom: BorderSide(color: galleryLine)),
        ),
        child: Row(
          children: [
            _GalleryArtworkThumbnail(hasImage: artwork.hasImage),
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
                    style: const TextStyle(fontSize: 9, color: galleryMuted),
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
                  style: const TextStyle(fontSize: 9, color: galleryBrown),
                ),
                const SizedBox(height: 3),
                const Text(
                  'View',
                  style: TextStyle(fontSize: 9, color: galleryMuted),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class GalleryExhibitionPreviewTile extends StatelessWidget {
  const GalleryExhibitionPreviewTile({required this.exhibition, super.key});

  final GalleryExhibition exhibition;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 42),
      padding: const EdgeInsets.symmetric(vertical: 7),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: galleryLine)),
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
                  style: const TextStyle(fontSize: 9, color: galleryMuted),
                ),
              ],
            ),
          ),
          Text(
            exhibition.dates,
            style: const TextStyle(fontSize: 9, color: galleryMuted),
          ),
        ],
      ),
    );
  }
}

class GalleryExhibitionCard extends StatelessWidget {
  const GalleryExhibitionCard({
    required this.exhibition,
    required this.isRsvped,
    required this.onRsvp,
    super.key,
  });

  final GalleryExhibition exhibition;
  final bool isRsvped;
  final VoidCallback onRsvp;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(border: Border.all(color: galleryLine)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            exhibition.title,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            '${exhibition.dates} • ${exhibition.location}',
            style: const TextStyle(fontSize: 8, color: Color(0xFF443D37)),
          ),
          const SizedBox(height: 8),
          Text(
            exhibition.description,
            style: const TextStyle(
              fontSize: 9,
              color: Color(0xFF443D37),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 9),
          SizedBox(
            height: 21,
            child: OutlinedButton(
              onPressed: isRsvped ? null : onRsvp,
              style: OutlinedButton.styleFrom(
                foregroundColor: galleryBrown,
                disabledForegroundColor: galleryBrown,
                side: const BorderSide(color: galleryBrown),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
                textStyle: const TextStyle(fontSize: 8),
              ),
              child: Text(isRsvped ? "RSVP'd" : 'RSVP'),
            ),
          ),
        ],
      ),
    );
  }
}

class GalleryArtistTile extends StatelessWidget {
  const GalleryArtistTile({required this.artist, super.key});

  final GalleryArtist artist;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 30),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: galleryLine)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(artist.name, style: const TextStyle(fontSize: 10)),
          ),
          Text(
            artist.specialty,
            style: const TextStyle(fontSize: 9, color: galleryMuted),
          ),
        ],
      ),
    );
  }
}

class _GalleryArtworkThumbnail extends StatelessWidget {
  const _GalleryArtworkThumbnail({required this.hasImage});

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
          style: TextStyle(fontSize: 7, color: galleryMuted),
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
