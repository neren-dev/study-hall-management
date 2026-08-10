import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/analytics/analytics_screen.dart';
import 'package:study_hall_management/features/hall/hall_screen.dart';
import 'package:study_hall_management/features/home/home_screen.dart';
import 'package:study_hall_management/features/plan_purchases/plan_purchases_screen.dart';
import 'package:study_hall_management/features/plans/plans_screen.dart';
import 'package:study_hall_management/features/settings/settings_screen.dart';
import 'package:study_hall_management/features/students/students_screen.dart';
import 'package:study_hall_management/features/visit_logs/visit_logs_screen.dart';
import 'package:study_hall_management/app/providers/selected_index_provider.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Drawer(
      child: ListView(
        children: Screen.values.map((screen) {
          final isSelected = ref.watch(selectedScreenProvider) == screen;
          return ListTile(
            leading: Icon(screen.iconData),
            selected: isSelected,
            selectedTileColor: Colors.blue,
            selectedColor: Colors.white,
            title: Text(screen.title),
            onTap: () {
              // if (!Navigator.canPop(context)) {
              //   return;
              // }
              if (isSelected) {
                Navigator.maybePop(context);
                return;
              }
              ref.read(selectedScreenProvider.notifier).changeScreen(screen);
              Navigator.maybePop(context);
            },
          );
        }).toList(),
      ),
    );
  }
}

enum Screen {
  home(title: 'Home', iconData: AppIcons.home, screen: HomeScreen()),
  students(
    title: 'Students',
    iconData: AppIcons.person,
    screen: StudentsScreen(),
  ),
  plans(title: 'Plans', iconData: AppIcons.editDocument, screen: PlansScreen()),
  hall(title: 'Hall', iconData: AppIcons.editTable, screen: HallScreen()),
  visitLogs(
    title: 'Visit Logs',
    iconData: AppIcons.history,
    screen: VisitLogsScreen(),
  ),
  planPurchases(
    title: 'Plan Purchases',
    iconData: AppIcons.payment,
    screen: PlanPurchasesScreen(),
  ),
  analytics(
    title: 'Analytics',
    iconData: AppIcons.analytics,
    screen: AnalyticsScreen(),
  ),
  settings(
    title: 'Settings',
    iconData: AppIcons.settings,
    screen: SettingsScreen(),
  );

  const Screen({
    required this.title,
    required this.iconData,
    required this.screen,
  });

  final String title;
  final IconData iconData;
  final Widget screen;
}
