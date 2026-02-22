import 'package:flutter/material.dart';

class CountryListSkeleton extends StatelessWidget {
  final int itemCount;

  const CountryListSkeleton({super.key, this.itemCount = 10});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: itemCount,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) => const _SkeletonTile(),
    );
  }
}

class _SkeletonTile extends StatelessWidget {
  const _SkeletonTile();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final base = theme.colorScheme.onSurface.withValues(alpha: 0.06);
    final highlight = theme.colorScheme.onSurface.withValues(alpha: 0.12);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOut,
      builder: (context, t, _) {
        final color = Color.lerp(base, highlight, (t - 0.5).abs() * 2) ?? base;
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 28,
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(8)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 14,
                      width: 160,
                      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(999)),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      height: 12,
                      width: 110,
                      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(999)),
                    ),
                  ],
                ),
              ),
              Container(
                height: 16,
                width: 16,
                decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(4)),
              ),
            ],
          ),
        );
      },
    );
  }
}
