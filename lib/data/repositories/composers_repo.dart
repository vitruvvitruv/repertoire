import 'package:drift/drift.dart';
import 'package:rxdart/rxdart.dart';

import '../database.dart';
import '../dto/composer_dto.dart';

class ComposerRepository {
  final AppDatabase db;

  ComposerRepository(this.db);

  /// Alphabetisch nach Nachname, dann Vorname
  Stream<List<ComposerRow>> watchAllSortedByName() {
    return (db.select(db.composers)..orderBy([
          (c) => OrderingTerm(expression: c.name),
          (c) => OrderingTerm(expression: c.firstName),
        ]))
        .watch();
  }

  /// Nach Geburtsjahr (älteste zuerst)
  /// Komponisten ohne Geburtsjahr kommen ans Ende
  Stream<List<ComposerRow>> watchAllSortedByBirthYear() {
    return (db.select(db.composers)..orderBy([
          (c) => OrderingTerm(
            expression: c.birthYear,
            mode: OrderingMode.asc,
            nulls: NullsOrder.last,
          ),
          (c) => OrderingTerm(expression: c.name),
          (c) => OrderingTerm(expression: c.firstName),
        ]))
        .watch();
  }

  Future<int> insertComposer(ComposerDto dto) {
    return db
        .into(db.composers)
        .insert(
          ComposersCompanion(
            name: Value(dto.name),
            firstName: Value(dto.firstName),
            birthYear: Value(dto.birthYear),
            deathYear: Value(dto.deathYear),
            epoch: dto.epoch != null ? Value(dto.epoch) : const Value.absent(),
          ),
        );
  }

  Stream<bool> watchCanDeleteComposer(int composerId) {
    return Rx.combineLatest2<int, int, bool>(
      watchWorkCountForComposer(composerId),
      watchEditionCountForComposer(composerId),
      (workCount, editionCount) => workCount == 0 && editionCount == 0,
    );
  }

  Stream<int> watchWorkCountForComposer(int composerId) {
    return (db.selectOnly(db.works)
          ..addColumns([db.works.id.count()])
          ..where(db.works.composerId.equals(composerId)))
        .watchSingle()
        .map((row) => row.read(db.works.id.count()) ?? 0);
  }

  Stream<int> watchEditionCountForComposer(int composerId) {
    return (db.selectOnly(db.editions)
          ..addColumns([db.editions.id.count()])
          ..where(db.editions.composerId.equals(composerId)))
        .watchSingle()
        .map((row) => row.read(db.editions.id.count()) ?? 0);
  }

  Future<void> deleteComposer(int composerId) {
    return (db.delete(
      db.composers,
    )..where((c) => c.id.equals(composerId))).go();
  }

  Future<void> updateComposerById({required int id, required ComposerDto dto}) {
    return (db.update(db.composers)..where((c) => c.id.equals(id))).write(
      ComposersCompanion(
        name: Value(dto.name),
        firstName: Value(dto.firstName),
        birthYear: Value(dto.birthYear),
        deathYear: Value(dto.deathYear),
        epoch: dto.epoch != null ? Value(dto.epoch) : const Value.absent(),
      ),
    );
  }
}
