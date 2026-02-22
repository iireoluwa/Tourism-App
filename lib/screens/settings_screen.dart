import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/app_user.dart';
import '../state/providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final uid = ref.watch(localUidProvider);
    final themeMode = ref.watch(themeModeProvider);
    final themeController = ref.read(themeControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Appearance', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          SegmentedButton<ThemeMode>(
            segments: const [
              ButtonSegment(value: ThemeMode.system, label: Text('System')),
              ButtonSegment(value: ThemeMode.light, label: Text('Light')),
              ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
            ],
            selected: {themeMode},
            onSelectionChanged: (set) {
              final mode = set.first;
              themeController.setForUser(uid: uid, preference: preferenceFromThemeMode(mode));
            },
          ),
          const SizedBox(height: 22),
          Text('Data', style: theme.textTheme.titleLarge),
          const SizedBox(height: 10),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Clear cached data'),
            subtitle: const Text('Removes saved country stories from this device.'),
            trailing: const Icon(Icons.delete_outline_rounded),
            onTap: () async {
              await ref.read(cacheServiceProvider).clearStoryCache();
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cache cleared.')));
              }
            },
          ),
        ],
      ),
    );
  }
}
