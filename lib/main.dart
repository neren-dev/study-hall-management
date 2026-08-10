import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/navigation/app_navigator.dart';
import 'package:study_hall_management/core/themes/app_theme.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects.dart';
import 'package:study_hall_management/features/shared/logic/state/effects/app_effects_notifier.dart';
import 'package:study_hall_management/features/shared/logic/state/preferences/theme_notifier.dart';
import 'package:study_hall_management/features/splash_screen/app_startup_screen.dart';
import 'package:study_hall_management/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, ref) {
    // Listens for global application effects at the top-level widget and handles them appropriately.
    // Ensures that effects are processed once and then cleared to avoid repeated execution.
    ref.listen<AppEffect?>(globalEffectProvider, (_, next) async {
      if (next != null) {
        await handleAppEffect(next, ref);
        ref.read(globalEffectProvider.notifier).clear();
      }
    });

    return MaterialApp(
      title: 'Study Hall Management',
      navigatorKey: rootNavigatorKey,
      themeMode: ref.watch(uiThemeAsyncProvider).value ?? ThemeMode.system,
      darkTheme: AppTheme.dark(),
      theme: AppTheme.light(),
      home: const AppStartupScreen(),
    );
  }
}
