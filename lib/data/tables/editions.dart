import 'package:drift/drift.dart';

import 'composers.dart';

@DataClassName('EditionRow')
class Editions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get publisher => text()();
  TextColumn get editor => text().nullable()();
  IntColumn get composerId => integer().nullable().references(Composers, #id)();
  BoolColumn get isSammelausgabe =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get isUrtext => boolean().withDefault(const Constant(false))();
}
