import 'package:flutter/material.dart';

import '../../data/database.dart';
import '../../theme/app_colors.dart';

/// Generic list tile for displaying a composer and their items (works or editions).
///
/// [T] is the item type (WorkWithComposer, PublisherEditionGroup, etc.)
/// [buildItemWidget] builds the widget(s) for the items.
class ComposerItemsListTile<T> extends StatelessWidget {
  final ComposerRow? composer;
  final List<T> items;
  final List<Widget> Function(List<T>, ComposerRow?) buildItemWidget;
  final String? fallbackComposerLabel;

  const ComposerItemsListTile({
    super.key,
    required this.composer,
    required this.items,
    required this.buildItemWidget,
    this.fallbackComposerLabel,
  });

  @override
  Widget build(BuildContext context) {
    final title = _buildTitle();

    return Card(
      elevation: 1.5,
      color: Colors.white,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.bronzeText,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: buildItemWidget(items, composer),
          ),
        ),
      ),
    );
  }

  String _buildTitle() {
    if (fallbackComposerLabel != null) {
      return fallbackComposerLabel!;
    }
    if (composer != null) {
      return '${composer!.name}, ${composer!.firstName}';
    }
    return 'Verschiedene Komponisten';
  }
}
