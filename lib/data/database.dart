import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:repertoire/data/dto/edition_with_composer.dart';
import 'package:repertoire/data/dto/work_with_composer.dart';

import 'enums/epoch.dart';
import 'enums/work_status.dart';
import 'tables/composers.dart';
import 'tables/editions.dart';
import 'tables/works.dart';
import 'tables/works_editions_relation.dart';

part 'database.g.dart';

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    // Holen des App-spezifischen Speicherorts
    final dbFolder = await getApplicationSupportDirectory();
    final file = File(p.join(dbFolder.path, 'my_database.sqlite'));
    return NativeDatabase(file);
  });
}

@DriftDatabase(tables: [Composers, Editions, Works, WorksEditionsRelation])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  Stream<List<WorkWithComposer>> watchWorksWithComposer() {
    final query = select(works).join([
      leftOuterJoin(composers, composers.id.equalsExp(works.composerId)),
    ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return WorkWithComposer(
          work: row.readTable(works),
          composer: row.readTableOrNull(composers),
        );
      }).toList();
    });
  }

  Stream<List<EditionWithComposer>> watchEditionsWithComposer() {
    final query = select(editions).join([
      leftOuterJoin(composers, composers.id.equalsExp(editions.composerId)),
    ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return EditionWithComposer(
          edition: row.readTable(editions),
          composer: row.readTableOrNull(composers),
        );
      }).toList();
    });
  }

  Stream<List<WorkWithComposer>> watchWorksWithComposerForEdition(
    int editionId,
  ) {
    final query = select(works).join([
      innerJoin(
        worksEditionsRelation,
        worksEditionsRelation.workId.equalsExp(works.id),
      ),
      leftOuterJoin(composers, composers.id.equalsExp(works.composerId)),
    ])..where(worksEditionsRelation.editionId.equals(editionId));

    return query.watch().map((rows) {
      return rows.map((row) {
        return WorkWithComposer(
          work: row.readTable(works),
          composer: row.readTableOrNull(composers),
        );
      }).toList();
    });
  }

  Stream<List<EditionRow>> watchEditionsForWork(int workId) {
    final query = select(editions).join([
      innerJoin(
        worksEditionsRelation,
        worksEditionsRelation.editionId.equalsExp(editions.id),
      ),
    ])..where(worksEditionsRelation.workId.equals(workId));

    return query.watch().map((rows) {
      return rows.map((row) {
        return row.readTable(editions);
      }).toList();
    });
  }
}
