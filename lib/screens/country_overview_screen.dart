import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/country_details.dart';
import '../models/country_story.dart';
import '../state/providers.dart';
import '../widgets/narration_controls.dart';
import '../widgets/country_section_view.dart';
import '../widgets/section_card.dart';
import 'media_gallery_screen.dart';
import 'narration_screen.dart';

class CountryOverviewScreen extends ConsumerStatefulWidget {
  final String countryName;

  const CountryOverviewScreen({super.key, required this.countryName});

  @override
  ConsumerState<CountryOverviewScreen> createState() => _CountryOverviewScreenState();
}

class _CountryOverviewScreenState extends ConsumerState<CountryOverviewScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const List<_CountryTab> _tabs = [
    _CountryTab(keyName: 'history', title: 'History'),
    _CountryTab(keyName: 'culture', title: 'Culture'),
    _CountryTab(keyName: 'language', title: 'Language'),
    _CountryTab(keyName: 'food', title: 'Food'),
    _CountryTab(keyName: 'fashion', title: 'Fashion'),
    _CountryTab(keyName: 'touristSites', title: 'Tourist Sites'),
    _CountryTab(keyName: 'immigrationPolicies', title: 'Immigration Policies'),
    _CountryTab(keyName: 'localLogistics', title: 'Local Logistics'),
    _CountryTab(keyName: 'hotelsHousing', title: 'Hotels & Housing'),
    _CountryTab(keyName: 'educationSystem', title: 'Educational System'),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final detailsAsync = ref.watch(countryDetailsProvider(widget.countryName));

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.countryName),
        actions: [
          IconButton(
            tooltip: 'Media',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => MediaGalleryScreen(countryName: widget.countryName)),
            ),
            icon: const Icon(Icons.collections_rounded),
          ),
          IconButton(
            tooltip: 'Narration',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const NarrationScreen()),
            ),
            icon: const Icon(Icons.graphic_eq_rounded),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: detailsAsync.when(
        data: (details) {
          if (details == null) {
            final storyAsync = ref.watch(countryStoryProvider(widget.countryName));
            return storyAsync.when(
              data: (story) => _TabbedDetailsBody(
                controller: _tabController,
                tabs: _tabs,
                details: null,
                story: story,
              ),
              loading: () => _LoadingBody(controller: _tabController, tabs: _tabs),
              error: (_, _) => _ErrorBody(controller: _tabController, tabs: _tabs),
            );
          }

          return _TabbedDetailsBody(
            controller: _tabController,
            tabs: _tabs,
            details: details,
            story: null,
          );
        },
        loading: () => _LoadingBody(controller: _tabController, tabs: _tabs),
        error: (_, _) => _ErrorBody(controller: _tabController, tabs: _tabs),
      ),
    );
  }
}

class _LoadingBody extends StatelessWidget {
  final TabController controller;
  final List<_CountryTab> tabs;

  const _LoadingBody({required this.controller, required this.tabs});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TabsHeader(controller: controller, tabs: tabs),
        const Expanded(child: Center(child: CircularProgressIndicator())),
      ],
    );
  }
}

class _ErrorBody extends StatelessWidget {
  final TabController controller;
  final List<_CountryTab> tabs;

  const _ErrorBody({required this.controller, required this.tabs});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        _TabsHeader(controller: controller, tabs: tabs),
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Could not load content. Please try again.',
                style: theme.textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TabbedDetailsBody extends StatelessWidget {
  final TabController controller;
  final List<_CountryTab> tabs;
  final CountryDetails? details;
  final CountryStory? story;

  const _TabbedDetailsBody({
    required this.controller,
    required this.tabs,
    required this.details,
    required this.story,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TabsHeader(controller: controller, tabs: tabs),
        Expanded(
          child: TabBarView(
            controller: controller,
            children: tabs.map((t) {
              final content = _contentForTab(t.keyName, details: details, story: story);
              final narration = _narrationFor(content);

              return Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 18),
                child: SectionCard(
                  title: t.title,
                  child: Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.only(right: 4),
                          child: CountrySectionView(
                            content: content,
                            emptyText: 'This section will be available soon.',
                          ),
                        ),
                      ),
                      if (narration.trim().isNotEmpty) ...[
                        const SizedBox(height: 14),
                        NarrationControls(text: narration),
                      ],
                    ],
                  ),
                ),
              );
            }).toList(growable: false),
          ),
        ),
      ],
    );
  }

  String _narrationFor(CountrySectionContent content) {
    final t = content.text;
    if (t != null && t.trim().isNotEmpty) return t.trim();
    if (content.items.isNotEmpty) return content.items.join('\n\n');
    return '';
  }

  CountrySectionContent _contentForTab(
    String key, {
    required CountryDetails? details,
    required CountryStory? story,
  }) {
    if (details != null) {
      switch (key) {
        case 'history':
          return details.history;
        case 'culture':
          return details.culture;
        case 'language':
          return details.language;
        case 'food':
          return details.food;
        case 'fashion':
          return details.fashion;
        case 'touristSites':
          return details.touristSites;
        case 'immigrationPolicies':
          return details.immigrationPolicies;
        case 'localLogistics':
          return details.localLogistics;
        case 'hotelsHousing':
          return details.hotelsHousing;
        case 'educationSystem':
          return details.educationSystem;
      }
    }

    if (story != null) {
      switch (key) {
        case 'history':
          return CountrySectionContent(text: story.overview, images: const [], items: const []);
        case 'culture':
          return CountrySectionContent(text: null, images: const [], items: story.didYouKnow);
        case 'food':
          return CountrySectionContent(text: null, images: const [], items: story.foods);
        case 'touristSites':
          return CountrySectionContent(text: null, images: const [], items: story.landmarks);
      }
    }

    return CountrySectionContent.empty();
  }
}

class _TabsHeader extends StatelessWidget {
  final TabController controller;
  final List<_CountryTab> tabs;

  const _TabsHeader({required this.controller, required this.tabs});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
      child: TabBar(
        controller: controller,
        isScrollable: true,
        dividerColor: Colors.transparent,
        labelColor: theme.colorScheme.primary,
        unselectedLabelColor: theme.colorScheme.onSurface.withValues(alpha: 0.7),
        labelStyle: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
        unselectedLabelStyle: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
        indicator: BoxDecoration(
          color: theme.colorScheme.primary.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(999),
        ),
        indicatorPadding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
        tabAlignment: TabAlignment.start,
        tabs: tabs
            .map(
              (t) => Tab(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(t.title),
                ),
              ),
            )
            .toList(growable: false),
      ),
    );
  }
}

class _CountryTab {
  final String keyName;
  final String title;

  const _CountryTab({required this.keyName, required this.title});
}
