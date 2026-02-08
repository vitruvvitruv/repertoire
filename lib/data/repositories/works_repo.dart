import 'package:drift/drift.dart';
import 'package:rxdart/rxdart.dart';

import '../database.dart';
import '../dto/composer_work_list.dart';
import '../dto/work_dto.dart';
import '../dto/work_with_composer.dart';
import '../enums/work_status.dart';
import 'composers_repo.dart';

class WorkRepository {
  final AppDatabase db;
  final ComposerRepository composerRepo;

  WorkRepository(this.db) : composerRepo = ComposerRepository(db);

  Stream<List<ComposerWorkList>> watchWorksGroupedByComposerSortedByName({
    Set<WorkStatus>? statusFilter,
  }) {
    return Rx.combineLatest2(
      composerRepo.watchAllSortedByName(),
      db.watchWorksWithComposer(),
      (List<ComposerRow> composers, List<WorkWithComposer> works) {
        return _groupByComposer(composers, works, statusFilter: statusFilter);
      },
    );
  }

  Stream<List<ComposerWorkList>> watchWorksGroupedByComposerSortedByBirthYear({
    Set<WorkStatus>? statusFilter,
  }) {
    return Rx.combineLatest2(
      composerRepo.watchAllSortedByBirthYear(),
      db.watchWorksWithComposer(),
      (List<ComposerRow> composers, List<WorkWithComposer> works) {
        return _groupByComposer(composers, works, statusFilter: statusFilter);
      },
    );
  }

  // ─────────────────────────────────────────────
  // Zentrale Implementierung
  // ─────────────────────────────────────────────

  List<ComposerWorkList> _groupByComposer(
    List<ComposerRow> composers,
    List<WorkWithComposer> worksWithComposer, {
    Set<WorkStatus>? statusFilter,
  }) {
    final result = <ComposerWorkList>[];

    for (final composer in composers) {
      var works = worksWithComposer
          .where((r) => r.composer?.id == composer.id)
          .toList();

      if (statusFilter != null) {
        works = works
            .where((r) => statusFilter.contains(r.work.status))
            .toList();
      }

      if (works.isEmpty) continue;

      works.sort((a, b) {
        final aOpus = a.work.opus ?? '';
        final bOpus = b.work.opus ?? '';
        return aOpus.compareTo(bOpus);
      });

      result.add(ComposerWorkList(composer: composer, works: works));
    }

    return result;
  }

  Future<int> insertWork(WorkDto dto) {
    return db
        .into(db.works)
        .insert(
          WorksCompanion(
            title: Value(dto.title),
            composerId: Value(dto.composerId ?? 0),
            opus: Value(dto.opus),
            key: Value(dto.key),
            movements: Value(dto.movements),
            lastPracticedYear: Value(dto.lastPracticedYear),
            status: Value(dto.status),
          ),
        );
  }

  Future<void> updateWorkById({required int id, required WorkDto dto}) {
    return (db.update(db.works)..where((w) => w.id.equals(id))).write(
      WorksCompanion(
        title: Value(dto.title),
        composerId: Value(dto.composerId ?? 0),
        opus: Value(dto.opus),
        key: Value(dto.key),
        movements: Value(dto.movements),
        lastPracticedYear: Value(dto.lastPracticedYear),
        status: Value(dto.status),
      ),
    );
  }
}
