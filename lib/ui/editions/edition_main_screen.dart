import 'package:flutter/material.dart';
import 'package:repertoire/data/dto/composer_edition_list.dart';

import '../../data/dto/edition_with_composer.dart';
import '../../data/repositories/editions_repo.dart';
import '../../services/settings_service.dart';
import '../../theme/app_colors.dart';
import '../globalWidgets/global_app_bar.dart';
import 'add_edition_dialog.dart';
import 'composer_with_editions_list_tile.dart';
import 'edition_detail_screen.dart';

class EditionMainScreen extends StatefulWidget {
  final EditionRepository editionRepo;

  const EditionMainScreen({super.key, required this.editionRepo});

  @override
  State<EditionMainScreen> createState() => _EditionMainScreenState();
}

class _EditionMainScreenState extends State<EditionMainScreen> {
  int? _selectedEditionId;

  bool get _isDetailView => _selectedEditionId != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.contentBackground,
      appBar: _buildAppBar(context),
      body: _buildEditionStream(context),
    );
  }

  Widget _buildEditionStream(BuildContext context) {
    return StreamBuilder<ComposerSort>(
      stream: settingsService.composerSortStream,
      initialData: settingsService.currentComposerSort,
      builder: (context, sortSnapshot) {
        final sort = sortSnapshot.data ?? ComposerSort.name;

        final stream = sort == ComposerSort.name
            ? widget.editionRepo.watchEditionsGroupedByComposerSortedByName()
            : widget.editionRepo
                  .watchEditionsGroupedByComposerSortedByBirthYear();

        return StreamBuilder<List<ComposerEditionList>>(
          stream: stream,
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(child: CircularProgressIndicator());
            }

            return _buildBody(context, snapshot.data!);
          },
        );
      },
    );
  }

  Widget _buildBody(BuildContext context, List<ComposerEditionList> data) {
    if (_selectedEditionId != null) {
      final editionWithComposer = _findEditionById(data, _selectedEditionId!);

      if (editionWithComposer == null) {
        _selectedEditionId = null;
        return _buildEditionList(context, data);
      }

      return EditionDetailScreen(
        editionWithComposer: editionWithComposer,
        editionRepo: widget.editionRepo,
        onDelete: _clearSelection,
        onEditFinished: _onEditFinished,
      );
    }

    return _buildEditionList(context, data);
  }

  Widget _buildEditionList(
    BuildContext context,
    List<ComposerEditionList> data,
  ) {
    if (data.isEmpty) {
      return const Center(child: Text('Noch keine Noten vorhanden.'));
    }

    return ListView.builder(
      itemCount: data.length,
      itemBuilder: (context, index) {
        return ComposerWithEditionsListTile(
          composerWithEditions: data[index],
          onEditionSelected: (edition, _) {
            setState(() {
              _selectedEditionId = edition.id;
            });
          },
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return GlobalAppBar(
      title: _isDetailView ? 'Detailansicht' : 'Noten',
      leftAction: _isDetailView
          ? IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: _backToList,
            )
          : IconButton(
              icon: const Icon(Icons.add),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) =>
                      AddEditionDialog(editionRepo: widget.editionRepo),
                );
              },
            ),
    );
  }

  EditionWithComposer? _findEditionById(
    List<ComposerEditionList> lists,
    int editionId,
  ) {
    for (final group in lists) {
      for (final peg in group.publisherEditionGroups) {
        for (final e in peg.editions) {
          if (e.id == editionId) {
            return EditionWithComposer(edition: e, composer: group.composer);
          }
        }
      }
    }
    return null;
  }

  void _backToList() {
    setState(() {
      _selectedEditionId = null;
    });
  }

  void _clearSelection() {
    setState(() {
      _selectedEditionId = null;
    });
  }

  void _onEditFinished() {
    setState(() {});
  }
}
