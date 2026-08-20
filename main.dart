import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'screens/home_screen.dart';
import 'services/connectivity_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase options are supplied by platform-specific generated files in a real
  // Firebase project. The app remains runnable in demo mode if initialization is
  // unavailable, which makes offline/error states safe to exercise.
  try {
    await Firebase.initializeApp();
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );
  } catch (_) {
    // Demo mode uses the repository's local fallback data.
  }

  runApp(const ProviderScope(child: WeekFiveApp()));
}

class WeekFiveApp extends ConsumerWidget {
  const WeekFiveApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(connectivityProvider);
    return MaterialApp(
      title: 'FieldNotes',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const HomeScreen(),
    );
  }
}
