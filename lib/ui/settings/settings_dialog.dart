import 'package:flutter/material.dart';

import '../../services/settings_service.dart';
import '../../theme/app_colors.dart';

class SettingsDialog extends StatefulWidget {
  final SettingsService settingsService;

  const SettingsDialog({super.key, required this.settingsService});

  @override
  State<SettingsDialog> createState() => _SettingsDialogState();
}

class _SettingsDialogState extends State<SettingsDialog> {
  late ComposerSort _selectedSort;

  @override
  void initState() {
    super.initState();
    _selectedSort = widget.settingsService.currentComposerSort;
  }

  void _onSortSelected(ComposerSort sort) {
    setState(() {
      _selectedSort = sort;
    });
    widget.settingsService.setComposerSort(sort);
    // Dialog bleibt offen, nur UI wird aktualisiert
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.lightGoldBackground,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text(
        'Einstellungen',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          color: AppColors.metalGold,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Komponisten sortieren nach',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 12),
            ...ComposerSort.values.map((sort) {
              final isSelected = _selectedSort == sort;

              return Card(
                color: isSelected ? AppColors.metalGold : Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                margin: const EdgeInsets.symmetric(vertical: 4),
                child: ListTile(
                  title: Text(
                    sort == ComposerSort.name ? 'Alphabetisch' : 'Geburtsjahr',
                  ),
                  trailing: isSelected
                      ? const Icon(
                          Icons.check,
                          color: AppColors.appBarForeground,
                        )
                      : null,
                  onTap: () => _onSortSelected(sort),
                ),
              );
            }).toList(),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Schliessen'),
        ),
      ],
    );
  }
}
