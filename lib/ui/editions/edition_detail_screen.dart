import 'package:flutter/material.dart';

import '../../data/dto/edition_with_composer.dart';
import '../../data/dto/work_with_composer.dart';
import '../../data/repositories/editions_repo.dart';
import '../../theme/app_colors.dart';
import '../globalWidgets/composer_header.dart';
import 'add_edition_dialog.dart';

class EditionDetailScreen extends StatefulWidget {
  final EditionWithComposer editionWithComposer;
  final EditionRepository editionRepo;
  final VoidCallback onDelete;
  final VoidCallback onEditFinished;

  const EditionDetailScreen({
    super.key,
    required this.editionWithComposer,
    required this.editionRepo,
    required this.onDelete,
    required this.onEditFinished,
  });

  @override
  State<EditionDetailScreen> createState() => _EditionDetailScreenState();
}

class _EditionDetailScreenState extends State<EditionDetailScreen> {
  late Stream<List<WorkWithComposer>> _worksStream;
  bool _hasLinkedWorks = false;

  @override
  void initState() {
    super.initState();
    _worksStream = widget.editionRepo.db.watchWorksWithComposerForEdition(
      widget.editionWithComposer.edition.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 16),
          _buildDetailCard(context),
          const SizedBox(height: 24),
          _buildActions(context),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return ComposerHeader(
      composer: widget.editionWithComposer.composer,
      title: widget.editionWithComposer.edition.title,
    );
  }

  Widget _buildActions(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              foregroundColor: AppColors.metalGold,
            ),
            icon: const Icon(Icons.edit),
            label: const Text('Bearbeiten'),
            onPressed: () async {
              await showDialog(
                context: context,
                builder: (_) => AddEditionDialog(
                  editionRepo: widget.editionRepo,
                  edition: widget.editionWithComposer.edition,
                ),
              );
              widget.onEditFinished();
            },
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              foregroundColor: _hasLinkedWorks
                  ? Colors.black38
                  : AppColors.metalGold,
              backgroundColor: _hasLinkedWorks ? Colors.grey : null,
            ),
            icon: const Icon(Icons.delete),
            label: const Text('Löschen'),
            onPressed: _hasLinkedWorks
                ? null
                : () => _confirmAndDelete(context),
          ),
        ),
      ],
    );
  }

  Widget _buildDetailCard(BuildContext context) {
    final edition = widget.editionWithComposer.edition;
    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailRow('Verlag', edition.publisher),
            _detailRow(
              'Editor',
              edition.editor == null || edition.editor!.trim().isEmpty
                  ? '—'
                  : edition.editor!,
            ),
            _detailRow('Urtext', edition.isUrtext ? 'Ja' : 'Nein'),
            _detailRow(
              'Sammelausgabe',
              edition.isSammelausgabe ? 'Ja' : 'Nein',
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            const Text(
              'Repertoire:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.bronzeTextDark,
              ),
            ),
            const SizedBox(height: 8),
            StreamBuilder<List<WorkWithComposer>>(
              stream: _worksStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox(
                    height: 20,
                    child: CircularProgressIndicator(),
                  );
                }

                final works = snapshot.data ?? [];
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) {
                    setState(() {
                      _hasLinkedWorks = works.isNotEmpty;
                    });
                  }
                });

                if (works.isEmpty) {
                  return Text(
                    'Keine Werke verknüpft',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: works
                      .map(
                        (workWithComposer) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text(
                            '${workWithComposer.work.title} (${workWithComposer.work.opus ?? '—'})',
                            style: const TextStyle(color: AppColors.bronzeText),
                          ),
                        ),
                      )
                      .toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.bronzeTextDark,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: AppColors.bronzeText),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirmAndDelete(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Noten löschen'),
          content: const Text('Möchtest du diesen Eintrag wirklich löschen?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Abbrechen'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Löschen'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    await widget.editionRepo.deleteEdition(
      widget.editionWithComposer.edition.id,
    );
    widget.onDelete();
  }
}
