import 'package:study_hall_management/data/db/app_database.dart';

class PlanPurchaseDayGroup {
  final DateTime day;
  final List<PlanPurchase> items;

  const PlanPurchaseDayGroup({required this.day, required this.items});
}

List<PlanPurchaseDayGroup> groupPlanPurchases(List<PlanPurchase> purchases) {
  final groups = <PlanPurchaseDayGroup>[];

  DateTime? currentDay;

  for (final purchase in purchases) {
    final day = DateTime(
      purchase.purchasedAt.year,
      purchase.purchasedAt.month,
      purchase.purchasedAt.day,
    );

    if (currentDay != day) {
      currentDay = day;
      groups.add(PlanPurchaseDayGroup(day: day, items: []));
    }

    groups.last.items.add(purchase);
  }

  return groups;
}
