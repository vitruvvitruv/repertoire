import '../database.dart';
import 'publisher_edition_group.dart';

class ComposerEditionList {
  final ComposerRow? composer;
  final List<PublisherEditionGroup> publisherEditionGroups;

  bool get hasComposer => composer != null;

  ComposerEditionList({
    required this.composer,
    required this.publisherEditionGroups,
  });
}
