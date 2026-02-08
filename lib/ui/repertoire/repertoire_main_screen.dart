import 'package:flutter/material.dart';

import '../../data/dto/composer_work_list.dart';
import '../../data/dto/work_with_composer.dart';
import '../../data/enums/work_status.dart';
import '../../data/repositories/works_repo.dart';
import '../../services/settings_service.dart';
import '../../theme/app_colors.dart';
import '../globalWidgets/global_app_bar.dart';
import 'add_repertoire_dialog.dart';
import 'composer_with_repertoire_list_tile.dart';
import 'repertoire_detail_screen.dart';

class RepertoireMainScreen extends StatefulWidget {
  final WorkRepository workRepo;

  const RepertoireMainScreen({super.key, required this.workRepo});

  @override
  State<RepertoireMainScreen> createState() => _RepertoireMainScreenState();
}

class _RepertoireMainScreenState extends State<RepertoireMainScreen> {
  int? _selectedWorkId;

  bool get _isDetailView => _selectedWorkId != null;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.contentBackground,
      appBar: _buildAppBar(context),
      body: _buildWorkStream(context),
    );
  }

  Widget _buildWorkStream(BuildContext context) {
    return StreamBuilder<ComposerSort>(
      stream: settingsService.composerSortStream,
      initialData: settingsService.currentComposerSort,
      builder: (context, sortSnapshot) {
        final sort = sortSnapshot.data ?? ComposerSort.name;

        final stream = sort == ComposerSort.name
            ? widget.workRepo.watchWorksGroupedByComposerSortedByName(
                statusFilter: {WorkStatus.active, WorkStatus.repertoire},
              )
            : widget.workRepo.watchWorksGroupedByComposerSortedByBirthYear(
                statusFilter: {WorkStatus.active, WorkStatus.repertoire},
              );

        return StreamBuilder<List<ComposerWorkList>>(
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

  Widget _buildBody(BuildContext context, List<ComposerWorkList> data) {
    if (_selectedWorkId != null) {
      final w = _findWorkById(data, _selectedWorkId!);
      if (w == null) {
        _selectedWorkId = null;
        return _buildWorkList(context, data);
      }

      return RepertoireDetailScreen(
        workWithComposer: w,
        workRepo: widget.workRepo,
        onDelete: _clearSelection,
        onEditFinished: _onEditFinished,
      );
    }

    return _buildWorkList(context, data);
  }

  Widget _buildWorkList(BuildContext context, List<ComposerWorkList> data) {
    if (data.isEmpty) {
      return const Center(child: Text('Noch kein Repertoire vorhanden.'));
    }

    return ListView.builder(
      itemCount: data.length,
      itemBuilder: (context, index) {
        return ComposerWithRepertoireListTile(
          composerWithWorks: data[index],
          onWorkSelected: (work, _) {
            setState(() => _selectedWorkId = work.id);
          },
        );
      },
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return GlobalAppBar(
      title: _isDetailView ? 'Detailansicht' : 'Repertoire',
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
                      AddRepertoireDialog(workRepo: widget.workRepo),
                );
              },
            ),
    );
  }

  WorkWithComposer? _findWorkById(List<ComposerWorkList> lists, int workId) {
    for (final group in lists) {
      for (final w in group.works) {
        if (w.work.id == workId) return w;
      }
    }
    return null;
  }

  void _backToList() => setState(() => _selectedWorkId = null);

  void _clearSelection() => setState(() => _selectedWorkId = null);

  void _onEditFinished() => setState(() {});
}
