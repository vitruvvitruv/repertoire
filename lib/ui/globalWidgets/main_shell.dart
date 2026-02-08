import 'package:flutter/material.dart';
import 'package:repertoire/data/repositories/works_repo.dart';
import 'package:repertoire/ui/repertoire/repertoire_main_screen.dart';

import '../../data/enums/app_tab.dart';
import '../../data/repositories/composers_repo.dart';
import '../../data/repositories/editions_repo.dart';
import '../activeList/active_list_main_screen.dart';
import '../composers/composer_main_screen.dart';
import '../editions/edition_main_screen.dart';
import '../wishList/wishlist_main_screen.dart';
import 'global_navigation_bar.dart';

class MainShell extends StatefulWidget {
  final ComposerRepository composerRepo;
  final WorkRepository workRepo;
  final EditionRepository editionRepo;

  const MainShell({
    super.key,
    required this.composerRepo,
    required this.editionRepo,
    required this.workRepo,
  });

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  AppTab _currentTab = AppTab.repertoire; // start

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
      bottomNavigationBar: GlobalNavigationBar(
        currentTab: _currentTab,
        onTabSelected: (tab) {
          setState(() => _currentTab = tab);
        },
      ),
    );
  }

  Widget _buildBody() {
    switch (_currentTab) {
      case AppTab.repertoire:
        return RepertoireMainScreen(workRepo: widget.workRepo);

      case AppTab.inArbeit:
        return ActiveListMainScreen(workRepo: widget.workRepo);

      case AppTab.noten:
        return EditionMainScreen(editionRepo: widget.editionRepo);

      case AppTab.komponisten:
        return ComposerMainScreen(composerRepo: widget.composerRepo);

      case AppTab.wunschliste:
        return WishlistMainScreen(workRepo: widget.workRepo);
    }
  }
}
