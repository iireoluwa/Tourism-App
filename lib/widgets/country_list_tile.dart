import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../models/country_index_entry.dart';

class CountryListTile extends StatefulWidget {
  final CountryIndexEntry country;
  final VoidCallback onTap;

  const CountryListTile({
    super.key,
    required this.country,
    required this.onTap,
  });

  @override
  State<CountryListTile> createState() => _CountryListTileState();
}

class _CountryListTileState extends State<CountryListTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final baseColor = theme.colorScheme.surface;
    final hoverOverlay = theme.colorScheme.primary.withValues(alpha: 0.06);

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Semantics(
        button: true,
        label: '${widget.country.name}, ${widget.country.continent ?? 'Unknown continent'}',
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: _hovered ? Color.alphaBlend(hoverOverlay, baseColor) : baseColor,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Semantics(
              label: '${widget.country.name}, ${widget.country.continent ?? 'Unknown continent'}',
              child: Row(
                children: [
                  _Flag(url: widget.country.flagUrl, semanticsLabel: '${widget.country.name} flag'),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.country.name, style: theme.textTheme.titleLarge),
                        const SizedBox(height: 2),
                        Text(
                          widget.country.continent ?? 'Unknown continent',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: theme.colorScheme.onSurface.withValues(alpha: 0.55)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Flag extends StatelessWidget {
  final String? url;
  final String semanticsLabel;

  const _Flag({required this.url, required this.semanticsLabel});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final u = url;
    if (u == null || u.trim().isEmpty) {
      return Container(
        width: 42,
        height: 28,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(Icons.flag_rounded, size: 16, color: theme.colorScheme.onSurface.withValues(alpha: 0.55)),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Semantics(
        label: semanticsLabel,
        image: true,
        child: CachedNetworkImage(
          imageUrl: u,
          width: 42,
          height: 28,
          fit: BoxFit.cover,
          placeholder: (context, _) => Container(
            width: 42,
            height: 28,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
          ),
          errorWidget: (context, _, __) => Container(
            width: 42,
            height: 28,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(Icons.flag_rounded, size: 16, color: theme.colorScheme.onSurface.withValues(alpha: 0.55)),
          ),
        ),
      ),
    );
  }
}
