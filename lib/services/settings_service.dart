import 'package:rxdart/rxdart.dart';

enum ComposerSort { name, birthYear }

class SettingsService {
  // Globaler Stream für Composer-Sortierung
  final _composerSortController = BehaviorSubject<ComposerSort>.seeded(
    ComposerSort.name,
  );

  Stream<ComposerSort> get composerSortStream => _composerSortController.stream;
  ComposerSort get currentComposerSort => _composerSortController.value;

  void setComposerSort(ComposerSort sort) {
    _composerSortController.add(sort);
  }

  void dispose() {
    _composerSortController.close();
  }
}

// Globale Instanz
final settingsService = SettingsService();
