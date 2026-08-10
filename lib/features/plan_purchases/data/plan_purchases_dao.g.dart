// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_purchases_dao.dart';

// ignore_for_file: type=lint
mixin _$PlanPurchasesDaoMixin on DatabaseAccessor<AppDatabase> {
  $PlanPurchasesTable get planPurchases => attachedDatabase.planPurchases;
  PlanPurchasesDaoManager get managers => PlanPurchasesDaoManager(this);
}

class PlanPurchasesDaoManager {
  final _$PlanPurchasesDaoMixin _db;
  PlanPurchasesDaoManager(this._db);
  $$PlanPurchasesTableTableManager get planPurchases =>
      $$PlanPurchasesTableTableManager(_db.attachedDatabase, _db.planPurchases);
}
