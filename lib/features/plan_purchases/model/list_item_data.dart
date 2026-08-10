import 'package:study_hall_management/data/db/app_database.dart';

sealed class PlansPurchaseListItemData {}

class TimeHeaderData extends PlansPurchaseListItemData {
  TimeHeaderData(this.time);

  final DateTime time;
}

class PlanPurchaseRecordData extends PlansPurchaseListItemData {
  PlanPurchaseRecordData(this.item);

  final PlanPurchase item;
}
