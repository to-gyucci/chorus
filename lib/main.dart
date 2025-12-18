import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:chorus/core/theme/app_theme.dart';
import 'package:chorus/features/home/presentation/providers/home_provider.dart';
import 'package:chorus/routing/app_router.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Supabase 초기화
  await Supabase.initialize(
    url: 'https://fluugysoecnyqedhjzyy.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZsdXVneXNvZWNueXFlZGhqenl5Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjU4NjM5MTIsImV4cCI6MjA4MTQzOTkxMn0.jxdY7GjCJzCTnworEGnk9usOw5WHSNCyKKNwRYZowiQ',
  );

  // SharedPreferences를 미리 초기화하여 requireValue 사용 안전성 확보
  final sharedPreferences = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(sharedPreferences),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'Chorus - Learn English with Songs',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: router,
    );
  }
}
