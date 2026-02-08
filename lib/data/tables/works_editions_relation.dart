import 'package:drift/drift.dart';

import 'editions.dart';
import 'works.dart';

class WorksEditionsRelation extends Table {
  IntColumn get workId => integer().references(Works, #id)();

  IntColumn get editionId => integer().references(Editions, #id)();

  @override
  Set<Column> get primaryKey => {workId, editionId};
}
