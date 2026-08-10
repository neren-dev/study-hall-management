import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/themes/app_icons.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/features/home/logic/active_students_profiles_provider.dart';
import 'package:study_hall_management/features/home/widgets/plans/expiry_info_dialog.dart';

class HomeFAB extends ConsumerWidget {
  const HomeFAB({super.key});

  @override
  Widget build(BuildContext context, ref) {
    final activeStudentsProfiles = ref
        .watch(activeStudentsProfilesProvider)
        .value;
    final int count = _countExpired(activeStudentsProfiles ?? []);
    return Badge.count(
      count: count,
      isLabelVisible: count != 0,
      backgroundColor: Colors.red,
      textColor: Colors.white,
      alignment: Alignment.topRight,
      child: FloatingActionButton(
        tooltip: 'Check Expired Plans',
        heroTag: 'Home FAB',
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) => const ExpiryInfoDialog(),
          );
        },
        child: const Icon(AppIcons.infoRounded),
      ),
    );
  }
}

int _countExpired(List<ActiveStudentProfile> activeStudentsProfiles) {
  return activeStudentsProfiles.fold<int>(0, (previousValue, element) {
    if (element.currentPlan.isPlanExpired ||
        element.currentPlan.isSessionExpired) {
      return previousValue + 1;
    } else {
      return previousValue;
    }
  });
}
