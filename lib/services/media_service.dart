import '../models/media_item.dart';

class MediaService {
  Future<List<MediaItem>> getMedia({required String countryName}) async {
    final query = Uri.encodeComponent(countryName);

    return [
      MediaItem(
        type: MediaType.image,
        title: '$countryName — Street life',
        url: 'https://source.unsplash.com/featured/1200x800/?$query,street',
        caption: 'A quick visual slice of everyday life.',
      ),
      MediaItem(
        type: MediaType.image,
        title: '$countryName — Landmark',
        url: 'https://source.unsplash.com/featured/1200x800/?$query,landmark',
        caption: 'Iconic places and the details around them.',
      ),
      MediaItem(
        type: MediaType.image,
        title: '$countryName — Food',
        url: 'https://source.unsplash.com/featured/1200x800/?$query,food',
        caption: 'Taste is memory—start here.',
      ),
      const MediaItem(
        type: MediaType.video,
        title: 'Short cultural reel (sample)',
        url: 'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
        caption: 'Placeholder sample video. Swap for curated country clips later.',
      ),
    ];
  }
}
