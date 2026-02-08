import 'package:flutter/material.dart';

import '../../data/database.dart';

class ComposerHeader extends StatelessWidget {
  final ComposerRow? composer;
  final String title;

  const ComposerHeader({
    super.key,
    required this.composer,
    required this.title,
  });

  String _buildComposerLabel() {
    if (composer == null) return 'Verschiedene Komponisten';

    final base = '${composer!.name}, ${composer!.firstName}';
    final parts = <String>[];
    if (composer!.birthYear != null && composer!.deathYear != null) {
      parts.add('${composer!.birthYear}–${composer!.deathYear}');
    } else if (composer!.birthYear != null) {
      parts.add('geb. ${composer!.birthYear}');
    } else if (composer!.deathYear != null) {
      parts.add('†${composer!.deathYear}');
    }

    if (parts.isEmpty) return base;
    final years = parts.join('').replaceAll('–', ' - ');
    return '$base ($years)';
  }

  @override
  Widget build(BuildContext context) {
    final composerLabel = _buildComposerLabel();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(composerLabel, style: const TextStyle()),
        Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
