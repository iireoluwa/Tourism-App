import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_gate.dart';
import 'state/providers.dart';
import 'theme/app_theme.dart';

class TourApp extends ConsumerWidget {
  const TourApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(themeSyncProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'Tour',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      home: const AppGate(),
    );
  }
}
