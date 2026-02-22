enum MediaType { image, video }

class MediaItem {
  final MediaType type;
  final String title;
  final String url;
  final String? caption;

  const MediaItem({
    required this.type,
    required this.title,
    required this.url,
    this.caption,
  });
}
