import 'package:drift/drift.dart';

import '../enums/work_status.dart';
import 'composers.dart';

@DataClassName('WorkRow')
class Works extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  IntColumn get composerId => integer().references(Composers, #id)();
  TextColumn get opus => text().nullable()();
  TextColumn get key => text().nullable()();
  TextColumn get movements => text().nullable()();
  IntColumn get lastPracticedYear => integer().nullable()();
  TextColumn get status =>
      textEnum<WorkStatus>().withDefault(const Constant('repertoire'))();
}
