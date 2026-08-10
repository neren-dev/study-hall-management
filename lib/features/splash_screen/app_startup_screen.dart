import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/app/providers/plan_maintenance_service.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/app/app_screen.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/home/logic/active_students_profiles_provider.dart';
import 'package:study_hall_management/features/splash_screen/states/app_startup_load_provider.dart';
import 'package:study_hall_management/features/students/logic/student_repo.dart';

class AppStartupScreen extends ConsumerStatefulWidget {
  const AppStartupScreen({super.key});

  @override
  ConsumerState<AppStartupScreen> createState() => _AppStartupScreenState();
}

class _AppStartupScreenState extends ConsumerState<AppStartupScreen> {
  String status = 'Loading study hall data...';

  AppStartupLoad get notifier => ref.read(appStartupLoadProvider.notifier);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initialize();
    });
  }

  Future<void> _initialize() async {
    setState(() {
      status = 'Loading study hall data...';
    });

    await notifier.loadDbData();

    setState(() {
      status = 'Resetting daily plans...';
    });

    await notifier.resetDailyPlansDataForInactiveStudents();

    final profiles = await ref.read(activeStudentsProfilesProvider.future);

    await PlanMaintenanceService.run(
      notifier: StudentRepo(db: ref.read(db)),
      activeStudentsProfile: profiles,
      now: DateTime.now(),
      resetInactivePlans: () => ref
          .read(appStartupLoadProvider.notifier)
          .resetDailyPlansDataForInactiveStudents(),
    );

    setState(() {
      status = 'Preparing dashboard...';
    });

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, _) => const AppScreen(),
        transitionsBuilder: (_, animation, _, child) {
          return FadeTransition(opacity: animation, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0.9, end: 1),
                    duration: const Duration(seconds: 1),
                    curve: Curves.easeInOut,
                    builder: (context, value, child) {
                      return Transform.scale(scale: value, child: child);
                    },
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF2196F3),
                      ),
                      child: const Icon(AppIcons.localLibraryRounded, size: 72),
                    ),
                  ),
          
                  const SizedBox(height: 32),
          
                  Text(
                    'Study Hall Management',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
          
                  const SizedBox(height: 24),
          
                  const CircularProgressIndicator(),
          
                  const SizedBox(height: 16),
          
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: Text(status, key: ValueKey(status)),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
