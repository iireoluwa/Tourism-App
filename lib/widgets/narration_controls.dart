import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/tts_controller.dart';
import '../state/providers.dart';

class NarrationControls extends ConsumerWidget {
  final String text;

  const NarrationControls({super.key, required this.text});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ttsState = ref.watch(ttsControllerProvider);
    final controller = ref.read(ttsControllerProvider.notifier);

    final canPlay = text.trim().isNotEmpty;

    return Row(
      children: [
        IconButton.filledTonal(
          onPressed: canPlay ? () => controller.speak(text) : null,
          icon: const Icon(Icons.play_arrow_rounded),
        ),
        const SizedBox(width: 8),
        IconButton.filledTonal(
          onPressed: ttsState.status == TtsStatus.playing ? controller.pause : null,
          icon: const Icon(Icons.pause_rounded),
        ),
        const SizedBox(width: 8),
        IconButton.filledTonal(
          onPressed: ttsState.status != TtsStatus.stopped ? controller.stop : null,
          icon: const Icon(Icons.stop_rounded),
        ),
        const Spacer(),
        if (ttsState.error != null)
          Expanded(
            child: Text(
              ttsState.error!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Colors.redAccent),
            ),
          ),
      ],
    );
  }
}
