import 'package:study_hall_management/data/db/app_database.dart';

class VisitLogDayGroup {
  const VisitLogDayGroup({required this.day, required this.items});

  final DateTime day;
  final List<VisitLog> items;
}

List<VisitLogDayGroup> groupLogs(List<VisitLog> logs) {
  final groups = <VisitLogDayGroup>[];

  DateTime? currentDay;
  List<VisitLog> currentItems = [];

  for (final log in logs) {
    final day = DateTime(log.time.year, log.time.month, log.time.day);

    if (currentDay == null || currentDay != day) {
      if (currentItems.isNotEmpty) {
        groups.add(VisitLogDayGroup(day: currentDay!, items: currentItems));
      }

      currentDay = day;
      currentItems = [];
    }

    currentItems.add(log);
  }

  if (currentItems.isNotEmpty) {
    groups.add(VisitLogDayGroup(day: currentDay!, items: currentItems));
  }

  return groups;
}
