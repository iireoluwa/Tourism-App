import 'dart:async';

import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum TtsStatus { stopped, playing, paused }

class TtsState {
  final TtsStatus status;
  final String? currentText;
  final String? error;

  const TtsState({
    required this.status,
    this.currentText,
    this.error,
  });

  const TtsState.stopped() : this(status: TtsStatus.stopped);

  TtsState copyWith({TtsStatus? status, String? currentText, String? error}) {
    return TtsState(
      status: status ?? this.status,
      currentText: currentText ?? this.currentText,
      error: error,
    );
  }
}

class TtsController extends StateNotifier<TtsState> {
  final FlutterTts _tts;
  StreamSubscription? _completionSub;

  TtsController(this._tts) : super(const TtsState.stopped()) {
    _tts.setSpeechRate(0.46);
    _tts.setPitch(1.0);
    _tts.setVolume(1.0);

    _tts.setStartHandler(() {
      state = state.copyWith(status: TtsStatus.playing, error: null);
    });
    _tts.setPauseHandler(() {
      state = state.copyWith(status: TtsStatus.paused);
    });
    _tts.setCompletionHandler(() {
      state = const TtsState.stopped();
    });
    _tts.setErrorHandler((msg) {
      state = state.copyWith(status: TtsStatus.stopped, error: msg);
    });
  }

  Future<void> speak(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    state = state.copyWith(currentText: trimmed, error: null);

    await _tts.stop();
    await _tts.setLanguage('en-US');
    await _tts.speak(trimmed);
  }

  Future<void> pause() async {
    await _tts.pause();
  }

  Future<void> stop() async {
    await _tts.stop();
    state = const TtsState.stopped();
  }

  @override
  void dispose() {
    _completionSub?.cancel();
    _tts.stop();
    super.dispose();
  }
}
