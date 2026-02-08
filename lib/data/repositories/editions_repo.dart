import 'package:drift/drift.dart';
import 'package:rxdart/rxdart.dart';

import '../database.dart';
import '../dto/composer_edition_list.dart';
import '../dto/edition_dto.dart';
import '../dto/edition_with_composer.dart';
import '../dto/publisher_edition_group.dart';
import 'composers_repo.dart';

class EditionRepository {
  final AppDatabase db;
  final ComposerRepository composerRepo;

  EditionRepository(this.db) : composerRepo = ComposerRepository(db);

  /// Komponisten alphabetisch, Editionen hierarchisch
  Stream<List<ComposerEditionList>>
  watchEditionsGroupedByComposerSortedByName() {
    return Rx.combineLatest2(
      composerRepo.watchAllSortedByName(),
      db.watchEditionsWithComposer(),
      _groupByComposer,
    );
  }

  /// Komponisten nach Geburtsjahr, Editionen hierarchisch
  Stream<List<ComposerEditionList>>
  watchEditionsGroupedByComposerSortedByBirthYear() {
    return Rx.combineLatest2(
      composerRepo.watchAllSortedByBirthYear(),
      db.watchEditionsWithComposer(),
      _groupByComposer,
    );
  }

  // ─────────────────────────────────────────────
  // Zentrale Implementierung (rein synchron!)
  // ─────────────────────────────────────────────

  List<ComposerEditionList> _groupByComposer(
    List<ComposerRow> composers,
    List<EditionWithComposer> editionsWithComposer,
  ) {
    final result = <ComposerEditionList>[];

    for (final composer in composers) {
      final editionsForComposer = editionsWithComposer
          .where((e) => e.composer?.id == composer.id)
          .toList();

      if (editionsForComposer.isEmpty) continue;

      editionsForComposer.sort(_editionSort);

      result.add(
        ComposerEditionList(
          composer: composer,
          publisherEditionGroups: _groupByPublisher(editionsForComposer),
        ),
      );
    }

    final editionsWithoutComposer = editionsWithComposer
        .where((e) => e.composer == null)
        .toList();

    if (editionsWithoutComposer.isNotEmpty) {
      editionsWithoutComposer.sort(_editionSort);

      result.add(
        ComposerEditionList(
          composer: null,
          publisherEditionGroups: _groupByPublisher(editionsWithoutComposer),
        ),
      );
    }

    return result;
  }

  List<PublisherEditionGroup> _groupByPublisher(
    List<EditionWithComposer> editions,
  ) {
    final Map<String, List<EditionRow>> byPublisher = {};

    for (final e in editions) {
      final publisher = e.edition.publisher;
      byPublisher.putIfAbsent(publisher, () => []);
      byPublisher[publisher]!.add(e.edition);
    }

    return byPublisher.entries
        .map((e) => PublisherEditionGroup(publisher: e.key, editions: e.value))
        .toList();
  }

  int _editionSort(EditionWithComposer a, EditionWithComposer b) {
    final aEdition = a.edition;
    final bEdition = b.edition;

    // Publisher
    final publisherCompare = aEdition.publisher.compareTo(bEdition.publisher);
    if (publisherCompare != 0) return publisherCompare;

    // Sammelausgabe: true zuerst
    if (aEdition.isSammelausgabe != bEdition.isSammelausgabe) {
      return aEdition.isSammelausgabe ? -1 : 1;
    }

    // Titel
    return aEdition.title.compareTo(bEdition.title);
  }

  Future<int> insertEdition(EditionDto dto) {
    return db
        .into(db.editions)
        .insert(
          EditionsCompanion(
            title: Value(dto.title),
            publisher: Value(dto.publisher),
            editor: Value(dto.editor),
            composerId: Value(dto.composerId),
            isSammelausgabe: Value(dto.isSammelausgabe),
            isUrtext: Value(dto.isUrtext),
          ),
        );
  }

  Future<void> updateEditionById({required int id, required EditionDto dto}) {
    return (db.update(db.editions)..where((e) => e.id.equals(id))).write(
      EditionsCompanion(
        title: Value(dto.title),
        publisher: Value(dto.publisher),
        editor: Value(dto.editor),
        composerId: Value(dto.composerId),
        isSammelausgabe: Value(dto.isSammelausgabe),
        isUrtext: Value(dto.isUrtext),
      ),
    );
  }

  Future<void> deleteEdition(int editionId) {
    return (db.delete(db.editions)..where((c) => c.id.equals(editionId))).go();
  }
}
