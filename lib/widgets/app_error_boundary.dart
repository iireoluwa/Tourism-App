import 'package:flutter/material.dart';

class AppErrorBoundary {
  static void install() {
    ErrorWidget.builder = (details) {
      return Material(
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Something went wrong. Please restart the app.',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      );
    };
  }
}
