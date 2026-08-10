import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/plan_purchases.dart';
import 'package:study_hall_management/features/analytics/models/chart_point.dart';

part 'plan_purchases_dao.g.dart';

@DriftAccessor(tables: [PlanPurchases])
class PlanPurchasesDao extends DatabaseAccessor<AppDatabase>
    with _$PlanPurchasesDaoMixin {
  PlanPurchasesDao(super.db);

  Future<void> insert(PlanPurchase planLog) async {
    await into(planPurchases).insert(planLog);
  }

  Future<List<PlanPurchase>> getPage({
    required int limit,
    required String search,
    DateTime? from,
    DateTime? to,

    /// last loaded item time
    DateTime? cursor,
  }) async {
    final query = select(planPurchases);

    if (search.isNotEmpty) {
      /// like is case INsensitive for ascii chars
      query.where((tbl) => tbl.snapshotStudentName.like('%$search%'));
    }

    if (from != null) {
      query.where((tbl) => tbl.purchasedAt.isBiggerOrEqualValue(from));
    }

    if (to != null) {
      query.where((tbl) => tbl.purchasedAt.isSmallerOrEqualValue(to));
    }

    if (cursor != null) {
      query.where((tbl) => tbl.purchasedAt.isSmallerThanValue(cursor));
    }

    query.orderBy([(tbl) => OrderingTerm.desc(tbl.purchasedAt)]);

    query.limit(limit);

    return query.get();
  }

  Future<int> count({
    required String search,
    DateTime? from,
    DateTime? to,
  }) async {
    final countExp = planPurchases.studentId.count();

    final query = selectOnly(planPurchases)..addColumns([countExp]);

    if (search.isNotEmpty) {
      query.where(planPurchases.snapshotStudentName.like('%$search%'));
    }

    if (from != null) {
      query.where(planPurchases.purchasedAt.isBiggerOrEqualValue(from));
    }

    if (to != null) {
      query.where(planPurchases.purchasedAt.isSmallerOrEqualValue(to));
    }

    final row = await query.getSingle();

    return row.read(countExp) ?? 0;
  }

  Future<List<ChartPoint>> getRevenue(TimeGrouping grouping) async {
    final (groupBy, labelExpr) = switch (grouping) {
      TimeGrouping.day => (
        "date(purchased_at, 'unixepoch')",
        "date(purchased_at, 'unixepoch')",
      ),

      TimeGrouping.month => (
        "strftime('%Y-%m', purchased_at, 'unixepoch')",
        "date(purchased_at, 'unixepoch', 'start of month')",
      ),
    };

    final rows = await customSelect(
      '''
    SELECT
      $labelExpr AS label,
      SUM(price) AS revenue
    FROM plan_purchases
    GROUP BY $groupBy
    ORDER BY $groupBy
    ''',
      readsFrom: {planPurchases},
    ).get();

    return rows
        .map(
          (row) => ChartPoint(
            date: DateTime.parse(row.read<String>('label')),
            value: row.read<int>('revenue'),
          ),
        )
        .toList();
  }

  Future<List<PlanPurchase>> getLast100DaysPurchases() async {
    final now = DateTime.now();
    return (planPurchases.select()..where(
          (tbl) => tbl.purchasedAt.isBiggerThanValue(
            now.subtract(
              Duration(
                days: 100,
                hours: now.hour,
                minutes: now.minute,
                seconds: now.second,
              ),
            ),
          ),
        ))
        .get();
  }

  Future<void> deletePurchasesOlderThan100Days() async {
    final now = DateTime.now();

    await (planPurchases.delete()..where(
          (tbl) => tbl.purchasedAt.isSmallerThanValue(
            DateTime.now().subtract(
              Duration(
                days: 100,
                hours: now.hour,
                minutes: now.minute,
                seconds: now.second,
              ),
            ),
          ),
        ))
        .go();
  }
}
