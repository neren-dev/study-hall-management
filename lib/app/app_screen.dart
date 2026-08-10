import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/app/providers/app_shell_reset_provider.dart';
import 'package:study_hall_management/app/providers/plan_maintenance_provider.dart';

import 'package:study_hall_management/app/widgets/app_drawer.dart';
import 'package:study_hall_management/app/providers/selected_index_provider.dart';

class AppScreen extends ConsumerStatefulWidget {
  const AppScreen({super.key});

  @override
  ConsumerState<AppScreen> createState() => _AppScreenState();
}

class _AppScreenState extends ConsumerState<AppScreen> {
  @override
  Widget build(BuildContext context) {
    Screen screenSelected = ref.watch(selectedScreenProvider);

    final resetId = ref.watch(appShellResetProvider);

    /// this is only being watched to keep it alive
    ref.watch(planMaintenanceProvider);

    return Builder(
      builder: (context) {
        return IndexedStack(
          key: ValueKey(resetId),
          index: Screen.values.indexOf(screenSelected),
          children: Screen.values.map((e) => e.screen).toList(),
        );
      },
    );
  }
}
