import 'package:flutter/material.dart';

import '../../data/database.dart';
import '../../data/dto/edition_dto.dart';
import '../../data/repositories/editions_repo.dart';
import '../../theme/app_colors.dart'; // Enthält AppColors.metalGold etc.

class AddEditionDialog extends StatefulWidget {
  final EditionRepository editionRepo;
  final EditionRow? edition;

  const AddEditionDialog({super.key, required this.editionRepo, this.edition});

  @override
  State<AddEditionDialog> createState() => _AddEditionDialogState();
}

class _AddEditionDialogState extends State<AddEditionDialog> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _publisherController = TextEditingController();
  final _editorController = TextEditingController();
  int? _selectedComposerId;
  bool _isSammelausgabe = false;
  bool _isUrtext = false;
  List<ComposerRow> _composers = [];

  @override
  void initState() {
    super.initState();
    _loadComposers();
    final e = widget.edition;
    if (e != null) {
      _titleController.text = e.title;
      _publisherController.text = e.publisher;
      _editorController.text = e.editor?.toString() ?? '';
      _selectedComposerId = e.composerId;
      _isSammelausgabe = e.isSammelausgabe;
      _isUrtext = e.isUrtext;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _publisherController.dispose();
    _editorController.dispose();
    super.dispose();
  }

  Future<void> _loadComposers() async {
    final db = widget.editionRepo.db;
    final composers = await db.select(db.composers).get();

    setState(() {
      _composers = composers;
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final dto = EditionDto(
      title: _titleController.text.trim(),
      publisher: _publisherController.text.trim(),
      editor: _editorController.text.trim(),
      composerId: _selectedComposerId,
      isSammelausgabe: _isSammelausgabe,
      isUrtext: _isUrtext,
    );

    if (widget.edition == null) {
      await widget.editionRepo.insertEdition(dto);
    } else {
      await widget.editionRepo.updateEditionById(
        id: widget.edition!.id,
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

  Widget _buildCheckbox({
    required String label,
    required bool value,
    required ValueChanged<bool?> onChanged,
  }) {
    return CheckboxListTile(
      value: value,
      onChanged: onChanged,
      title: Text(label),
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget _buildComposerDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: DropdownButtonFormField<int?>(
        initialValue: _selectedComposerId,
        decoration: _inputDecoration('Komponist'),
        items: [
          const DropdownMenuItem<int?>(
            value: null,
            child: Text('— kein Komponist —'),
          ),
          ..._composers.map(
            (c) => DropdownMenuItem<int?>(
              value: c.id,
              child: Text('${c.name}, ${c.firstName}'),
            ),
          ),
        ],
        onChanged: (val) => setState(() => _selectedComposerId = val),
        style: const TextStyle(color: Colors.black87),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.edition == null ? 'Neuen Noten hinzufügen' : 'Noten bearbeiten',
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
              _buildTextField(_titleController, 'Titel', required: true),
              _buildComposerDropdown(),
              _buildTextField(_publisherController, 'Verlag', required: true),
              _buildTextField(
                _editorController,
                'Editor',
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 8),
              _buildCheckbox(
                label: 'Sammelausgabe',
                value: _isSammelausgabe,
                onChanged: (v) => setState(() => _isSammelausgabe = v ?? false),
              ),
              _buildCheckbox(
                label: 'Urtext',
                value: _isUrtext,
                onChanged: (v) => setState(() => _isUrtext = v ?? false),
              ),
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
            widget.edition == null ? 'Speichern' : 'Änderungen speichern',
          ),
        ),
      ],
    );
  }
}
