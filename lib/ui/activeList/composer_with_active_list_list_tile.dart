import 'package:flutter/material.dart';

import '../../data/database.dart';
import '../../data/dto/composer_work_list.dart';
import '../../data/dto/work_with_composer.dart';
import '../../theme/app_colors.dart';
import '../globalWidgets/composer_items_list_tile.dart';

class ComposerWithActiveListListTile extends StatelessWidget {
  final ComposerWorkList composerWithWorks;
  final void Function(WorkRow, ComposerRow?) onWorkSelected;

  const ComposerWithActiveListListTile({
    super.key,
    required this.composerWithWorks,
    required this.onWorkSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ComposerItemsListTile<WorkWithComposer>(
      composer: composerWithWorks.composer,
      items: composerWithWorks.works,
      buildItemWidget: (items, comp) => items.map((entry) {
        final w = entry.work;
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: InkWell(
            borderRadius: BorderRadius.circular(6),
            onTap: () => onWorkSelected(w, comp),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                _formatWorkTitle(w),
                style: const TextStyle(
                  color: AppColors.bronzeTextDark,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  String _formatWorkTitle(WorkRow w) {
    final opus = w.opus;
    if (opus == null || opus.trim().isEmpty) {
      return '• ${w.title}';
    }
    return '• ${w.title} (${opus.trim()})';
  }
}
