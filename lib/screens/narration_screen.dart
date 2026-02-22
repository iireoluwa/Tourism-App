import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/tts_controller.dart';
import '../state/providers.dart';

class NarrationScreen extends ConsumerWidget {
  const NarrationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final state = ref.watch(ttsControllerProvider);
    final controller = ref.read(ttsControllerProvider.notifier);

    final text = state.currentText;

    return Scaffold(
      appBar: AppBar(title: const Text('Narration')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Now playing', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                text?.trim().isNotEmpty == true ? text! : 'Nothing yet. Start narration from a card.',
                style: theme.textTheme.bodyLarge,
                maxLines: 8,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                IconButton.filledTonal(
                  onPressed: state.currentText?.trim().isNotEmpty == true ? () => controller.speak(state.currentText!) : null,
                  icon: const Icon(Icons.replay_rounded),
                ),
                const SizedBox(width: 10),
                IconButton.filledTonal(
                  onPressed: state.status == TtsStatus.playing ? controller.pause : null,
                  icon: const Icon(Icons.pause_rounded),
                ),
                const SizedBox(width: 10),
                IconButton.filledTonal(
                  onPressed: state.status != TtsStatus.stopped ? controller.stop : null,
                  icon: const Icon(Icons.stop_rounded),
                ),
                const Spacer(),
                Text(
                  state.status.name,
                  style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.7)),
                ),
              ],
            ),
            if (state.error != null) ...[
              const SizedBox(height: 12),
              Text(state.error!, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.redAccent)),
            ],
            const Spacer(),
            Text(
              'Tip: narration support varies by platform. On web, TTS may be limited by browser permissions.',
              style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6)),
            ),
          ],
        ),
      ),
    );
  }
}
