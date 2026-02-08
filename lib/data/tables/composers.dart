import 'package:drift/drift.dart';

import '../enums/epoch.dart';

@DataClassName('ComposerRow')
class Composers extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get firstName => text()();
  IntColumn get birthYear => integer().nullable()();
  IntColumn get deathYear => integer().nullable()();
  TextColumn get epoch => textEnum<Epoch>().nullable()();
}
