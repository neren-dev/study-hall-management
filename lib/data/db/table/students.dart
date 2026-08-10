import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

const uuid = Uuid();

class Students extends Table {
  TextColumn get id => text().clientDefault(() => uuid.v4())();

  TextColumn get name => text()();

  IntColumn get age => integer().nullable()();

  TextColumn get phoneNum => text().nullable()();

  DateTimeColumn get createdAt =>
      dateTime().clientDefault(() => DateTime.now())();

  DateTimeColumn get lastUpdatedAt =>
      dateTime().clientDefault(() => DateTime.now())();

  @override
  Set<Column> get primaryKey => {id};
}
