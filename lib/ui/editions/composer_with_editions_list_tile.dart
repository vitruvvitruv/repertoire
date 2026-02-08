import 'package:flutter/material.dart';

import '../../data/database.dart';
import '../../data/dto/composer_edition_list.dart';
import '../../data/dto/publisher_edition_group.dart';
import '../../theme/app_colors.dart';
import '../globalWidgets/composer_items_list_tile.dart';

class ComposerWithEditionsListTile extends StatelessWidget {
  final ComposerEditionList composerWithEditions;
  final void Function(EditionRow, ComposerRow?) onEditionSelected;

  const ComposerWithEditionsListTile({
    super.key,
    required this.composerWithEditions,
    required this.onEditionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return ComposerItemsListTile<PublisherEditionGroup>(
      composer: composerWithEditions.composer,
      items: composerWithEditions.publisherEditionGroups,
      fallbackComposerLabel: composerWithEditions.hasComposer
          ? null
          : 'Weitere',
      buildItemWidget: (items, comp) => items.map((entry) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: _PublisherBlock(
            publisher: entry.publisher,
            editions: entry.editions,
            composer: comp,
            onEditionSelected: onEditionSelected,
          ),
        );
      }).toList(),
    );
  }
}

class _PublisherBlock extends StatelessWidget {
  final String publisher;
  final List<EditionRow> editions;
  final ComposerRow? composer;
  final void Function(EditionRow, ComposerRow?) onEditionSelected;

  const _PublisherBlock({
    required this.publisher,
    required this.editions,
    required this.composer,
    required this.onEditionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          publisher,
          style: const TextStyle(
            color: AppColors.bronzeTextDark,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        ...editions.map(
          (e) => InkWell(
            borderRadius: BorderRadius.circular(6),
            onTap: () {
              onEditionSelected(e, composer);
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                _formatEditionTitle(e),
                style: const TextStyle(
                  color: AppColors.bronzeTextDark,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatEditionTitle(EditionRow e) {
    final editor = e.editor;
    if (editor == null || editor.trim().isEmpty) {
      return '• ${e.title}';
    }
    return '• ${e.title} (${editor.trim()})';
  }
}
