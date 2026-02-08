import 'package:flutter/material.dart';

enum AppTab { repertoire, inArbeit, noten, komponisten, wunschliste }

extension AppTabX on AppTab {
  IconData get icon {
    switch (this) {
      case AppTab.repertoire:
        return Icons.library_music;
      case AppTab.inArbeit:
        return Icons.play_circle;
      case AppTab.noten:
        return Icons.menu_book;
      case AppTab.komponisten:
        return Icons.person;
      case AppTab.wunschliste:
        return Icons.favorite_border;
    }
  }

  String get label {
    switch (this) {
      case AppTab.repertoire:
        return 'Repertoire';
      case AppTab.inArbeit:
        return 'In Arbeit';
      case AppTab.noten:
        return 'Noten';
      case AppTab.komponisten:
        return 'Komponisten';
      case AppTab.wunschliste:
        return 'Wunschliste';
    }
  }
}
