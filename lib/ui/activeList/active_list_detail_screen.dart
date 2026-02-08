import 'package:flutter/material.dart';

import '../../data/database.dart';
import '../../data/dto/work_dto.dart';
import '../../data/dto/work_with_composer.dart';
import '../../data/enums/work_status.dart';
import '../../data/repositories/works_repo.dart';
import '../../theme/app_colors.dart';
import '../globalWidgets/composer_header.dart';
import 'add_active_list_dialog.dart';

class ActiveListDetailScreen extends StatefulWidget {
  final WorkWithComposer workWithComposer;
  final WorkRepository workRepo;
  final VoidCallback onDelete;
  final VoidCallback onEditFinished;

  const ActiveListDetailScreen({
    super.key,
    required this.workWithComposer,
    required this.workRepo,
    required this.onDelete,
    required this.onEditFinished,
  });

  @override
  State<ActiveListDetailScreen> createState() => _ActiveListDetailScreenState();
}

class _ActiveListDetailScreenState extends State<ActiveListDetailScreen> {
  late Stream<List<EditionRow>> _editionsStream;

  @override
  void initState() {
    super.initState();
    _editionsStream = widget.workRepo.db.watchEditionsForWork(
      widget.workWithComposer.work.id,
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
      composer: widget.workWithComposer.composer,
      title: widget.workWithComposer.work.title,
    );
  }

  Widget _buildActions(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              foregroundColor: AppColors.metalGold,
            ),
            icon: const Icon(Icons.check_circle),
            label: const Text('Werk abgeschlossen'),
            onPressed: () => _markAsCompleted(context),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              foregroundColor: AppColors.metalGold,
            ),
            icon: const Icon(Icons.favorite_border),
            label: const Text('zurück in die Wunschliste'),
            onPressed: () => _moveToWishlist(context),
          ),
        ),
        const SizedBox(height: 12),
        const SizedBox(height: 12),
        Row(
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
                    builder: (_) => AddActiveListDialog(
                      workRepo: widget.workRepo,
                      work: widget.workWithComposer.work,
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
                  foregroundColor: AppColors.metalGold,
                ),
                icon: const Icon(Icons.delete),
                label: const Text('Löschen'),
                onPressed: () => _confirmAndDelete(context),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDetailCard(BuildContext context) {
    final w = widget.workWithComposer.work;
    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _detailRow('Opus', w.opus ?? '—'),
            _detailRow('Tonart', w.key ?? '—'),
            _detailRow('Sätze', w.movements ?? '—'),
            _detailRow('Zuletzt geübt', w.lastPracticedYear?.toString() ?? '—'),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),
            const Text(
              'Ausgaben:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.bronzeTextDark,
              ),
            ),
            const SizedBox(height: 8),
            StreamBuilder<List<EditionRow>>(
              stream: _editionsStream,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const SizedBox(
                    height: 20,
                    child: CircularProgressIndicator(),
                  );
                }

                final editions = snapshot.data ?? [];
                if (editions.isEmpty) {
                  return Text(
                    'Keine Ausgaben verknüpft',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: editions
                      .map(
                        (edition) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Text(
                            '${edition.title} (${edition.publisher})',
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
          title: const Text('Werk löschen'),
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

    await (widget.workRepo.db.delete(
      widget.workRepo.db.works,
    )..where((t) => t.id.equals(widget.workWithComposer.work.id))).go();
    widget.onDelete();
  }

  Future<void> _markAsCompleted(BuildContext context) async {
    final w = widget.workWithComposer.work;

    // Show congratulatory dialog
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Gratulation!'),
        content: const Text('Gratulation, gut geübt!'),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Danke!'),
          ),
        ],
      ),
    );

    final dto = WorkDto(
      title: w.title,
      composerId: w.composerId,
      opus: w.opus,
      key: w.key,
      movements: w.movements,
      lastPracticedYear: DateTime.now().year,
      status: WorkStatus.repertoire,
    );
    await widget.workRepo.updateWorkById(id: w.id, dto: dto);
    // go back to the active list (item is no longer active)
    widget.onDelete();
  }

  Future<void> _moveToWishlist(BuildContext context) async {
    final w = widget.workWithComposer.work;
    final dto = WorkDto(
      title: w.title,
      composerId: w.composerId,
      opus: w.opus,
      key: w.key,
      movements: w.movements,
      lastPracticedYear: null,
      status: WorkStatus.wishlist,
    );
    await widget.workRepo.updateWorkById(id: w.id, dto: dto);
    // go back to the active list
    widget.onDelete();
  }
}
