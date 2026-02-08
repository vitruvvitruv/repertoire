import 'package:flutter/material.dart';

import '../../data/database.dart';
import '../../data/repositories/composers_repo.dart';
import '../../services/settings_service.dart';
import '../../theme/app_colors.dart';
import '../globalWidgets/global_app_bar.dart';
import 'add_composer_dialog.dart';
import 'composer_list_tile.dart';

class ComposerMainScreen extends StatelessWidget {
  final ComposerRepository composerRepo;

  const ComposerMainScreen({super.key, required this.composerRepo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.contentBackground,
      appBar: _buildAppBar(context),
      body: _buildComposerList(context),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return GlobalAppBar(
      title: 'Komponisten',
      leftAction: IconButton(
        icon: const Icon(Icons.add),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AddComposerDialog(composerRepo: composerRepo),
          );
        },
      ),
    );
  }

  Widget _buildComposerList(BuildContext context) {
    return StreamBuilder<ComposerSort>(
      stream: settingsService.composerSortStream,
      initialData: settingsService.currentComposerSort,
      builder: (context, sortSnapshot) {
        final sort = sortSnapshot.data ?? ComposerSort.name;

        final Stream<List<ComposerRow>> composersStream =
            sort == ComposerSort.name
            ? composerRepo.watchAllSortedByName()
            : composerRepo.watchAllSortedByBirthYear();

        return StreamBuilder<List<ComposerRow>>(
          stream: composersStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text('Fehler: ${snapshot.error}'));
            }

            final composers = snapshot.data ?? [];

            if (composers.isEmpty) {
              return const Center(
                child: Text('Noch keine Komponisten vorhanden.'),
              );
            }

            return ListView.builder(
              itemCount: composers.length,
              itemBuilder: (context, index) {
                final c = composers[index];

                return StreamBuilder<bool>(
                  stream: composerRepo.watchCanDeleteComposer(c.id),
                  builder: (context, canDeleteSnapshot) {
                    final canDelete = canDeleteSnapshot.data ?? false;

                    return ComposerListTile(
                      composer: c,
                      canDelete: canDelete,
                      composerRepo: composerRepo,
                      parentContext: context,
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
