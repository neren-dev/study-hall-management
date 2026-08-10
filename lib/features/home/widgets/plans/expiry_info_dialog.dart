import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:study_hall_management/core/widgets/dialogs/common_dialog.dart';
import 'package:study_hall_management/features/home/models/active_student_profile.dart';
import 'package:study_hall_management/features/home/logic/active_students_profiles_provider.dart';
import 'package:study_hall_management/app/providers/current_time_provider.dart';
import 'package:study_hall_management/features/home/widgets/plans/student_plan_ended_tile.dart';
import 'package:study_hall_management/core/widgets/texts/error.dart';
import 'package:study_hall_management/core/widgets/miscellaneous/loading.dart';
import 'package:study_hall_management/core/widgets/texts/no_data_found.dart';

class ExpiryInfoDialog extends ConsumerWidget {
  const ExpiryInfoDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeStudentsProfilesStream = ref.watch(
      activeStudentsProfilesProvider,
    );
    final currentTimeStream = ref.watch(currentTimeProvider);
    final DateTime now = currentTimeStream.value ?? DateTime.now();

    return AppCommonDialog(
      children: [
        const AppDialogTitle(title: 'Expired Plans Info'),
        ...activeStudentsProfilesStream.when(
          data: (activeStudentsProfiles) {
            if (activeStudentsProfiles.isEmpty) {
              return const [
                NoDataFoundText(
                  text: 'No active student\'s expired plan found.',
                ),
              ];
            }

            final List<ActiveStudentProfile> sessionExpiredPlans = [];

            final List<ActiveStudentProfile> validityExpiredPlans = [];

            for (final activeStudentProfile in activeStudentsProfiles) {
              final currentPlan = activeStudentProfile.currentPlan;

              final bool planExpired = !currentPlan.expiresAt.isAfter(now);

              if (planExpired) {
                validityExpiredPlans.add(activeStudentProfile);
              } else if (currentPlan.isSessionExpired) {
                // plan maintainence already, on every minute tick, updates active daily plan if session expired
                sessionExpiredPlans.add(activeStudentProfile);
              }
            }

            if (validityExpiredPlans.isEmpty && sessionExpiredPlans.isEmpty) {
              return const [NoDataFoundText(text: 'No expired plans found.')];
            }

            return [
              if (validityExpiredPlans.isNotEmpty)
                ExpansionTile(
                  title: Text(
                    'Validity Expired Plans || Count : ${validityExpiredPlans.length}',
                  ),
                  children: validityExpiredPlans.map<Widget>((student) {
                    return StudentPlanEndedTile(student: student);
                  }).toList(),
                ),
              if (sessionExpiredPlans.isNotEmpty)
                ExpansionTile(
                  title: Text(
                    'Session Expired Plans || Count : ${sessionExpiredPlans.length}',
                  ),
                  children: sessionExpiredPlans.map<Widget>((student) {
                    return StudentPlanEndedTile(student: student);
                  }).toList(),
                ),
            ];
          },
          error: (e, st) => [CustomErrorWidget(error: e, st: st)],
          loading: () => const [CustomLoadingWidget()],
        ),
      ],
    );
  }
}
