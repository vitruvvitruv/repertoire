import 'package:flutter/material.dart';

import '../../data/dto/work_dto.dart';
import '../../data/dto/work_with_composer.dart';
import '../../data/enums/work_status.dart';
import '../../data/repositories/works_repo.dart';
import '../../theme/app_colors.dart';
import '../globalWidgets/composer_header.dart';
import 'add_wishlist_dialog.dart';

class WishlistDetailScreen extends StatelessWidget {
  final WorkWithComposer workWithComposer;
  final WorkRepository workRepo;
  final VoidCallback onDelete;
  final VoidCallback onEditFinished;

  const WishlistDetailScreen({
    super.key,
    required this.workWithComposer,
    required this.workRepo,
    required this.onDelete,
    required this.onEditFinished,
  });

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
      composer: workWithComposer.composer,
      title: workWithComposer.work.title,
    );
  }

  Widget _buildDetailCard(BuildContext context) {
    final w = workWithComposer.work;
    return Card(
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _detailRow('Opus', w.opus ?? '—'),
            _detailRow('Tonart', w.key ?? '—'),
            _detailRow('Sätze', w.movements ?? '—'),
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

    await (workRepo.db.delete(
      workRepo.db.works,
    )..where((t) => t.id.equals(workWithComposer.work.id))).go();
    onDelete();
  }

  Future<void> _changeStatusToActive(BuildContext context) async {
    final w = workWithComposer.work;

    // Show motivational dialog
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Viel Spass!'),
        content: Text('Viel Spass beim Üben von ${w.title}.'),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Los geht\'s!'),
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
      status: WorkStatus.active,
    );
    await workRepo.updateWorkById(id: w.id, dto: dto);
    // Clear selection / go back to the wishlist main screen
    onDelete();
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
            icon: const Icon(Icons.play_arrow),
            label: const Text('Üben starten'),
            onPressed: () => _changeStatusToActive(context),
          ),
        ),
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
                    builder: (_) => AddWishlistDialog(
                      workRepo: workRepo,
                      work: workWithComposer.work,
                    ),
                  );
                  onEditFinished();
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
}
