import 'package:flutter/material.dart';

import '../../data/database.dart';
import '../../data/enums/epoch.dart';
import '../../data/repositories/composers_repo.dart';
import '../../theme/app_colors.dart';
import '../composers/add_composer_dialog.dart';

class ComposerListTile extends StatelessWidget {
  final ComposerRow composer;
  final bool canDelete;
  final ComposerRepository composerRepo;
  final BuildContext parentContext; // Kontext für Dialog

  const ComposerListTile({
    super.key,
    required this.composer,
    required this.canDelete,
    required this.composerRepo,
    required this.parentContext,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(composer.id),
      direction: canDelete
          ? DismissDirection.endToStart
          : DismissDirection.none,
      onDismissed: (_) => composerRepo.deleteComposer(composer.id),
      background: Container(
        color: canDelete ? AppColors.metalGold : Colors.grey,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      child: Card(
        elevation: 1.5,
        color: Colors.white,
        margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: ListTile(
          title: Text(
            '${composer.name}, ${composer.firstName}',
            style: const TextStyle(
              color: AppColors.bronzeText,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            _formatSubtitle(
              birthYear: composer.birthYear,
              deathYear: composer.deathYear,
              epoch: composer.epoch?.displayName,
            ),
            style: const TextStyle(color: AppColors.bronzeTextDark),
          ),
          trailing: Icon(
            Icons.delete,
            color: canDelete ? AppColors.metalGold : Colors.grey,
          ),
          onTap: () {
            showDialog(
              context: parentContext,
              builder: (_) => AddComposerDialog(
                composerRepo: composerRepo,
                composer: composer,
              ),
            );
          },
        ),
      ),
    );
  }

  String _formatSubtitle({int? birthYear, int? deathYear, String? epoch}) {
    final parts = <String>[];

    if (birthYear != null && deathYear != null) {
      parts.add('$birthYear–$deathYear');
    } else if (birthYear != null) {
      parts.add('geb. $birthYear');
    } else if (deathYear != null) {
      parts.add('†$deathYear');
    }

    if (epoch != null && epoch.isNotEmpty) {
      if (parts.isNotEmpty) {
        parts.add(', $epoch');
      } else {
        parts.add(epoch);
      }
    }

    return parts.join('');
  }
}
