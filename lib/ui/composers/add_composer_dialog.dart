import 'package:flutter/material.dart';

import '../../data/database.dart';
import '../../data/dto/composer_dto.dart';
import '../../data/enums/epoch.dart';
import '../../data/repositories/composers_repo.dart';
import '../../theme/app_colors.dart'; // Enthält AppColors.metalGold etc.

class AddComposerDialog extends StatefulWidget {
  final ComposerRepository composerRepo;
  final ComposerRow? composer;

  const AddComposerDialog({
    super.key,
    required this.composerRepo,
    this.composer,
  });

  @override
  State<AddComposerDialog> createState() => _AddComposerDialogState();
}

class _AddComposerDialogState extends State<AddComposerDialog> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _birthYearController = TextEditingController();
  final _deathYearController = TextEditingController();

  Epoch? _selectedEpoch;

  @override
  void initState() {
    super.initState();
    final c = widget.composer;
    if (c != null) {
      _nameController.text = c.name;
      _firstNameController.text = c.firstName;
      _birthYearController.text = c.birthYear?.toString() ?? '';
      _deathYearController.text = c.deathYear?.toString() ?? '';
      _selectedEpoch = c.epoch;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _firstNameController.dispose();
    _birthYearController.dispose();
    _deathYearController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final dto = ComposerDto(
      name: _nameController.text.trim(),
      firstName: _firstNameController.text.trim(),
      birthYear: int.tryParse(_birthYearController.text),
      deathYear: int.tryParse(_deathYearController.text),
      epoch: _selectedEpoch,
    );

    if (widget.composer == null) {
      await widget.composerRepo.insertComposer(dto);
    } else {
      await widget.composerRepo.updateComposerById(
        id: widget.composer!.id,
        dto: dto,
      );
    }

    if (mounted) Navigator.of(context).pop();
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(
        color: AppColors.metalGold, // Nobler Label-Ton
        fontWeight: FontWeight.w600,
      ),
      filled: true,
      fillColor: AppColors.lightGoldBackground, // Sanftes Gold als Hintergrund
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none, // Kein harter Rand
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    TextInputType? keyboardType,
    bool required = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextFormField(
        controller: controller,
        decoration: _inputDecoration(label),
        keyboardType: keyboardType,
        validator: required
            ? (value) => value == null || value.trim().isEmpty
                  ? '$label ist Pflicht'
                  : null
            : null,
        style: const TextStyle(
          color: Colors.black87, // Schriftfarbe innerhalb des Feldes
        ),
      ),
    );
  }

  Widget _buildEpochDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: DropdownButtonFormField<Epoch>(
        initialValue: _selectedEpoch,
        decoration: _inputDecoration('Epoche'),
        items: Epoch.values
            .map((e) => DropdownMenuItem(value: e, child: Text(e.displayName)))
            .toList(),
        onChanged: (val) => setState(() => _selectedEpoch = val),
        style: const TextStyle(color: Colors.black87),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.composer == null
            ? 'Neuen Komponisten hinzufügen'
            : 'Komponist bearbeiten',
        style: const TextStyle(
          color: AppColors.metalGold,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildTextField(_nameController, 'Nachname', required: true),
              _buildTextField(_firstNameController, 'Vorname', required: true),
              _buildTextField(
                _birthYearController,
                'Geburtsjahr',
                keyboardType: TextInputType.number,
              ),
              _buildTextField(
                _deathYearController,
                'Todesjahr',
                keyboardType: TextInputType.number,
              ),
              _buildEpochDropdown(),
            ],
          ),
        ),
      ),
      backgroundColor: AppColors.lightGoldBackground,
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Abbrechen'),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.metalGold,
            foregroundColor: Colors.white,
          ),
          onPressed: _submit,
          child: Text(
            widget.composer == null ? 'Speichern' : 'Änderungen speichern',
          ),
        ),
      ],
    );
  }
}
