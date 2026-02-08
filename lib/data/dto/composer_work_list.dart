import '../database.dart';
import 'work_with_composer.dart';

class ComposerWorkList {
  final ComposerRow composer;
  final List<WorkWithComposer> works;

  ComposerWorkList({required this.composer, required this.works});
}
