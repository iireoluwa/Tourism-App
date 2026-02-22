import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/country_details.dart';

class CountrySectionView extends StatelessWidget {
  final CountrySectionContent content;
  final String emptyText;

  const CountrySectionView({
    super.key,
    required this.content,
    required this.emptyText,
  });

  bool get _isEmpty {
    final t = content.text;
    return (t == null || t.trim().isEmpty) && content.images.isEmpty && content.items.isEmpty;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Text(
          emptyText,
          style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.75)),
        ),
      );
    }

    final children = <Widget>[];

    final text = content.text;
    if (text != null && text.trim().isNotEmpty) {
      children.add(Text(text.trim(), style: theme.textTheme.bodyLarge));
    }

    if (content.images.isNotEmpty) {
      if (children.isNotEmpty) children.add(const SizedBox(height: 14));
      children.add(_ImageStrip(urls: content.images));
    }

    if (content.items.isNotEmpty) {
      if (children.isNotEmpty) children.add(const SizedBox(height: 14));
      children.add(_BulletList(items: content.items));
    }

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _BulletList extends StatelessWidget {
  final List<String> items;

  const _BulletList({required this.items});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items
          .where((t) => t.trim().isNotEmpty)
          .map(
            (t) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7),
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(t, style: theme.textTheme.bodyLarge)),
                ],
              ),
            ),
          )
          .toList(growable: false),
    );
  }
}

class _ImageStrip extends StatelessWidget {
  final List<String> urls;

  const _ImageStrip({required this.urls});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final filtered = urls.where((u) => u.trim().isNotEmpty).toList(growable: false);
    if (filtered.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 160,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: filtered.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final u = filtered[i];
          return ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: CachedNetworkImage(
              imageUrl: u,
              width: 240,
              height: 160,
              fit: BoxFit.cover,
              placeholder: (context, _) => Container(
                width: 240,
                height: 160,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
              ),
              errorWidget: (context, _, __) => Container(
                width: 240,
                height: 160,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
                alignment: Alignment.center,
                child: Icon(Icons.image_not_supported_outlined, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
              ),
            ),
          );
        },
      ),
    );
  }
}
