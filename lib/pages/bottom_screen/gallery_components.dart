import 'package:artgallery/pages/bottom_screen/gallery_data.dart';
import 'package:artgallery/theme/theme_data.dart';
import 'package:flutter/material.dart';

const galleryBrown = applicationPrimaryColor;
const galleryMuted = applicationMutedColor;
const galleryLine = applicationLineColor;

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
            height: 44,
            child: TextField(
              controller: controller,
              onSubmitted: (_) => onSearch(),
              style: const TextStyle(fontSize: 14),
              decoration: InputDecoration(
                hintText: 'Search artworks...',
                hintStyle: const TextStyle(fontSize: 13, color: galleryMuted),
                filled: true,
                fillColor: const Color(0xFFFCFAF9),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 6),
        SizedBox(
          height: 44,
          child: ElevatedButton(
            onPressed: onSearch,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              minimumSize: Size.zero,
              textStyle: const TextStyle(fontSize: 13),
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
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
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
        constraints: const BoxConstraints(minHeight: 64),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: galleryLine)),
        ),
        child: Row(
          children: [
            _GalleryArtworkThumbnail(hasImage: artwork.hasImage),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    artwork.title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    artwork.artist,
                    style: const TextStyle(fontSize: 12, color: galleryMuted),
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
                  style: const TextStyle(fontSize: 12, color: galleryBrown),
                ),
                const SizedBox(height: 4),
                const Text(
                  'View',
                  style: TextStyle(fontSize: 11, color: galleryMuted),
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
      constraints: const BoxConstraints(minHeight: 52),
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: galleryLine)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exhibition.title, style: const TextStyle(fontSize: 12)),
                const SizedBox(height: 2),
                Text(
                  exhibition.location,
                  style: const TextStyle(fontSize: 11, color: galleryMuted),
                ),
              ],
            ),
          ),
          Text(
            exhibition.dates,
            style: const TextStyle(fontSize: 11, color: galleryMuted),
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
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFCFAF9),
        border: Border.all(color: galleryLine),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            exhibition.title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          Text(
            '${exhibition.dates} • ${exhibition.location}',
            style: const TextStyle(fontSize: 11, color: Color(0xFF443D37)),
          ),
          const SizedBox(height: 8),
          Text(
            exhibition.description,
            style: const TextStyle(
              fontSize: 12,
              color: Color(0xFF443D37),
              height: 1.35,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 32,
            child: OutlinedButton(
              onPressed: isRsvped ? null : onRsvp,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
                textStyle: const TextStyle(fontSize: 11),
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
      constraints: const BoxConstraints(minHeight: 42),
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: galleryLine)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(artist.name, style: const TextStyle(fontSize: 12)),
          ),
          Text(
            artist.specialty,
            style: const TextStyle(fontSize: 11, color: galleryMuted),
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
        width: 42,
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFFF5F3F1),
          borderRadius: BorderRadius.circular(3),
        ),
        child: const Text(
          'No image',
          style: TextStyle(fontSize: 9, color: galleryMuted),
        ),
      );
    }

    return Container(
      width: 42,
      height: 42,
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
          size: 24,
          color: Color(0xFF947B5B),
        ),
      ),
    );
  }
}
