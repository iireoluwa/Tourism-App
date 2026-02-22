import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'app.dart';
import 'widgets/app_error_boundary.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppErrorBoundary.install();
  await Hive.initFlutter();
  await Hive.openBox('tour_cache');
  runApp(const ProviderScope(child: TourApp()));
}
