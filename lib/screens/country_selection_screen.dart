import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/country.dart';
import '../models/country_index_entry.dart';
import '../state/providers.dart';
import '../widgets/country_list_skeleton.dart';
import '../widgets/country_list_tile.dart';
import '../widgets/primary_button.dart';
import 'country_overview_screen.dart';
import 'settings_screen.dart';

class CountrySelectionScreen extends ConsumerStatefulWidget {
  const CountrySelectionScreen({super.key});

  @override
  ConsumerState<CountrySelectionScreen> createState() => _CountrySelectionScreenState();
}

class _CountrySelectionScreenState extends ConsumerState<CountrySelectionScreen> {
  final TextEditingController _controller = TextEditingController();
  bool _detecting = false;
  String? _error;
  String? _continent;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openCountry(String name) {
    final country = name.trim();
    if (country.isEmpty) return;

    final uid = ref.read(localUidProvider);
    ref.read(userActivityControllerProvider).markRecentlyViewedCountry(uid: uid, countryName: country);

    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => CountryOverviewScreen(countryName: country)),
    );
  }

  Future<void> _detectCountry() async {
    setState(() {
      _detecting = true;
      _error = null;
    });

    try {
      final location = ref.read(locationServiceProvider);
      final detected = await location.detectCountryName();
      if (!mounted) return;

      if (detected == null) {
        setState(() {
          _error = 'Could not detect country. Check location permissions and try again.';
        });
        return;
      }

      _controller.text = detected;
      _openCountry(detected);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = 'Country detection failed. Try manual selection.';
      });
    } finally {
      if (mounted) {
        setState(() {
          _detecting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final query = _controller.text.trim().toLowerCase();

    final countriesAsync = ref.watch(countryIndexProvider);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Spacer(),
                  IconButton(
                    tooltip: 'Settings',
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => const SettingsScreen()),
                    ),
                    icon: const Icon(Icons.settings_rounded),
                  ),
                ],
              ),
              Text('Explore', style: theme.textTheme.displaySmall),
              const SizedBox(height: 8),
              Text(
                'Pick a country or let your location set the scene.',
                style: theme.textTheme.bodyLarge?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.75)),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: _controller,
                textInputAction: TextInputAction.search,
                onChanged: (_) => setState(() {}),
                onSubmitted: _openCountry,
                decoration: InputDecoration(
                  hintText: 'Enter a country (e.g., Japan)',
                  filled: true,
                  fillColor: theme.colorScheme.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              PrimaryButton(
                label: _detecting ? 'Detecting…' : 'Auto-detect via GPS',
                icon: Icons.my_location_rounded,
                onPressed: _detecting ? null : _detectCountry,
              ),
              if (_error != null) ...[
                const SizedBox(height: 10),
                Text(_error!, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.redAccent)),
              ],
              const SizedBox(height: 14),
              countriesAsync.when(
                data: (countries) {
                  final continents = countries
                      .map((c) => c.continent)
                      .whereType<String>()
                      .map((c) => c.trim())
                      .where((c) => c.isNotEmpty)
                      .toSet()
                      .toList(growable: false)
                    ..sort((a, b) => a.toLowerCase().compareTo(b.toLowerCase()));

                  List<CountryIndexEntry> list = countries;
                  if (_continent != null && _continent!.trim().isNotEmpty) {
                    final sel = _continent!.trim().toLowerCase();
                    list = list.where((c) => (c.continent ?? '').trim().toLowerCase() == sel).toList(growable: false);
                  }
                  if (query.isNotEmpty) {
                    list = list.where((c) => c.name.toLowerCase().contains(query)).toList(growable: false);
                  }
                  list = [...list]..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

                  return Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text('Countries', style: theme.textTheme.titleLarge)),
                            SizedBox(
                              width: 170,
                              child: DropdownButtonFormField<String?>(
                                value: _continent,
                                onChanged: (v) => setState(() => _continent = v),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: theme.colorScheme.surface,
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(14),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                                items: [
                                  const DropdownMenuItem<String?>(value: null, child: Text('All')),
                                  ...continents.map((c) => DropdownMenuItem<String?>(value: c, child: Text(c))),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: list.isEmpty
                              ? Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Text(
                                      'No countries match your search.',
                                      style: theme.textTheme.bodyLarge,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                )
                              : ListView.separated(
                                  itemCount: list.length,
                                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                                  itemBuilder: (context, index) {
                                    final c = list[index];
                                    return CountryListTile(country: c, onTap: () => _openCountry(c.name));
                                  },
                                ),
                        ),
                      ],
                    ),
                  );
                },
                loading: () => const Expanded(child: CountryListSkeleton()),
                error: (_, _) {
                  final curated = Country.curated
                      .where((c) => query.isEmpty || c.name.toLowerCase().contains(query))
                      .map(
                        (c) => CountryIndexEntry(
                          id: c.name.toLowerCase().trim(),
                          name: c.name,
                          flagUrl: null,
                          continent: null,
                        ),
                      )
                      .toList(growable: false)
                    ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));

                  return Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Suggested', style: theme.textTheme.titleLarge),
                        const SizedBox(height: 10),
                        Expanded(
                          child: ListView.separated(
                            itemCount: curated.length,
                            separatorBuilder: (_, _) => const SizedBox(height: 10),
                            itemBuilder: (context, index) {
                              final c = curated[index];
                              return CountryListTile(country: c, onTap: () => _openCountry(c.name));
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
