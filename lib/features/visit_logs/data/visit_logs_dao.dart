import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/visit_histories.dart';
import 'package:study_hall_management/features/analytics/models/chart_point.dart';

part 'visit_logs_dao.g.dart';

@DriftAccessor(tables: [VisitLogs])
class VisitLogsDao extends DatabaseAccessor<AppDatabase>
    with _$VisitLogsDaoMixin {
  VisitLogsDao(super.db);

  Future<void> insert(VisitLog visitLog) async {
    await into(visitLogs).insert(visitLog);
  }

  Future<List<VisitLog>> getPage({
    required int limit,
    required String search,
    StudentActionType? actionType,
    DateTime? from,
    DateTime? to,

    /// last loaded item time
    DateTime? cursor,
  }) async {
    final query = select(visitLogs);

    if (search.isNotEmpty) {
      /// like is case INsensitive for ascii chars
      query.where((tbl) => tbl.studentName.like('%$search%'));
    }

    if (actionType != null) {
      query.where((tbl) => tbl.actionType.equals(actionType.name));
    }

    if (from != null) {
      query.where((tbl) => tbl.time.isBiggerOrEqualValue(from));
    }

    if (to != null) {
      query.where((tbl) => tbl.time.isSmallerOrEqualValue(to));
    }

    if (cursor != null) {
      query.where((tbl) => tbl.time.isSmallerThanValue(cursor));
    }

    query.orderBy([(tbl) => OrderingTerm.desc(tbl.time)]);

    query.limit(limit);

    return query.get();
  }

  Future<int> count({
    required String search,
    StudentActionType? actionType,
    DateTime? from,
    DateTime? to,
  }) async {
    final countExp = visitLogs.studentId.count();

    final query = selectOnly(visitLogs)..addColumns([countExp]);

    if (search.isNotEmpty) {
      query.where(visitLogs.studentName.like('%$search%'));
    }

    if (actionType != null) {
      query.where(visitLogs.actionType.equals(actionType.name));
    }

    if (from != null) {
      query.where(visitLogs.time.isBiggerOrEqualValue(from));
    }

    if (to != null) {
      query.where(visitLogs.time.isSmallerOrEqualValue(to));
    }

    final row = await query.getSingle();

    return row.read(countExp) ?? 0;
  }

  Future<List<ChartPoint>> getVisitChartData(TimeGrouping grouping) async {
    final (groupBy, labelExpr) = switch (grouping) {
      TimeGrouping.day => (
        "date(time, 'unixepoch')",
        "date(time, 'unixepoch')",
      ),

      TimeGrouping.month => (
        "strftime('%Y-%m', time, 'unixepoch')",
        "date(time, 'unixepoch', 'start of month')",
      ),
    };

    final rows = await customSelect(
      '''
    SELECT
      $labelExpr AS label,
      COUNT(*) AS visits
    FROM visit_logs
    WHERE action_type = ?
    GROUP BY $groupBy
    ORDER BY $groupBy
    ''',
      variables: [Variable.withString(StudentActionType.enter.name)],
      readsFrom: {visitLogs},
    ).get();

    return rows
        .map(
          (row) => ChartPoint(
            date: DateTime.parse(row.read<String>('label')),
            value: row.read<int>('visits'),
          ),
        )
        .toList();
  }

  Future<List<VisitLog>> getLast100DaysLogs() async {
    final now = DateTime.now();
    return await (visitLogs.select()..where(
          (tbl) => tbl.time.isBiggerThanValue(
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

  Future<void> deleteLogsOlderThan100Days() async {
    final now = DateTime.now();

    await (visitLogs.delete()..where(
          (tbl) => tbl.time.isSmallerThanValue(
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
