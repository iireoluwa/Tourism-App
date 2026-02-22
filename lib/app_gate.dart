import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'screens/country_selection_screen.dart';
import 'screens/onboarding/onboarding_screen.dart';
import 'state/providers.dart';

class AppGate extends ConsumerWidget {
  const AppGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uid = ref.watch(localUidProvider);
    final localPrefs = ref.watch(localPrefsServiceProvider);
    final onboardingCompleted = localPrefs.getOnboardingCompleted(uid: uid);

    if (!onboardingCompleted) {
      return OnboardingScreen(uid: uid);
    }
    return const CountrySelectionScreen();
  }
}
