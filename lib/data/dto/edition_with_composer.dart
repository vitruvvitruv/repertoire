import '../database.dart';

class EditionWithComposer {
  final EditionRow edition;
  final ComposerRow? composer;

  EditionWithComposer({required this.edition, required this.composer});
}
