import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'database.g.dart';

class Events extends Table {
  TextColumn get id => text()();
  DateTimeColumn get occurredAt => dateTime()();
  IntColumn get tzOffsetMin => integer()();
  TextColumn get localDate => text()();
  TextColumn get kind => text().withDefault(const Constant('visit'))();
  DateTimeColumn get deletedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Events])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'cagometro'));

  @override
  int get schemaVersion => 1;
}