import 'package:study_hall_management/data/db/app_database.dart';

sealed class VisitLogListItemData {}

class TimeHeaderData extends VisitLogListItemData {
  TimeHeaderData(this.time);

  final DateTime time;
}

class VisitLogRecordData extends VisitLogListItemData {
  VisitLogRecordData(this.item);

  final VisitLog item;
}
