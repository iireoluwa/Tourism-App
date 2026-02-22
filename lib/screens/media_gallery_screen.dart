import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:video_player/video_player.dart';

import '../models/media_item.dart';
import '../state/providers.dart';

class MediaGalleryScreen extends ConsumerWidget {
  final String countryName;

  const MediaGalleryScreen({super.key, required this.countryName});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final mediaAsync = ref.watch(mediaProvider(countryName));

    return Scaffold(
      appBar: AppBar(title: const Text('Media')),
      body: mediaAsync.when(
        data: (items) {
          if (items.isEmpty) {
            return Center(child: Text('No media available yet.', style: theme.textTheme.bodyLarge));
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1,
            ),
            itemCount: items.length,
            itemBuilder: (context, i) {
              final item = items[i];
              return _MediaTile(item: item);
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Text('Could not load media.', style: theme.textTheme.bodyLarge),
          ),
        ),
      ),
    );
  }
}

class _MediaTile extends StatelessWidget {
  final MediaItem item;

  const _MediaTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => _MediaDetailScreen(item: item)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (item.type == MediaType.image)
              CachedNetworkImage(
                imageUrl: item.url,
                fit: BoxFit.cover,
                placeholder: (context, _) => Container(color: theme.colorScheme.onSurface.withValues(alpha: 0.08)),
                errorWidget: (_, _, _) => const Center(child: Icon(Icons.broken_image_rounded)),
              )
            else
              Container(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.08),
                child: const Center(child: Icon(Icons.play_circle_fill_rounded, size: 46)),
              ),
            Positioned(
              left: 12,
              right: 12,
              bottom: 10,
              child: Text(
                item.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MediaDetailScreen extends StatefulWidget {
  final MediaItem item;

  const _MediaDetailScreen({required this.item});

  @override
  State<_MediaDetailScreen> createState() => _MediaDetailScreenState();
}

class _MediaDetailScreenState extends State<_MediaDetailScreen> {
  VideoPlayerController? _videoController;

  @override
  void initState() {
    super.initState();
    if (widget.item.type == MediaType.video) {
      _videoController = VideoPlayerController.networkUrl(Uri.parse(widget.item.url))
        ..initialize().then((_) {
          if (mounted) setState(() {});
        });
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(widget.item.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  width: double.infinity,
                  color: theme.colorScheme.surface,
                  child: widget.item.type == MediaType.image
                      ? CachedNetworkImage(
                          imageUrl: widget.item.url,
                          fit: BoxFit.cover,
                          placeholder: (context, _) => Container(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.08),
                          ),
                          errorWidget: (_, _, _) => const Center(child: Icon(Icons.broken_image_rounded)),
                        )
                      : _buildVideo(theme),
                ),
              ),
            ),
            const SizedBox(height: 14),
            if (widget.item.caption != null)
              Text(
                widget.item.caption!,
                style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.8)),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildVideo(ThemeData theme) {
    final c = _videoController;
    if (c == null) return const SizedBox.shrink();

    if (!c.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    return Stack(
      children: [
        Center(child: AspectRatio(aspectRatio: c.value.aspectRatio, child: VideoPlayer(c))),
        Positioned(
          left: 12,
          bottom: 12,
          child: IconButton.filledTonal(
            onPressed: () {
              setState(() {
                if (c.value.isPlaying) {
                  c.pause();
                } else {
                  c.play();
                }
              });
            },
            icon: Icon(c.value.isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded),
          ),
        ),
      ],
    );
  }
}
