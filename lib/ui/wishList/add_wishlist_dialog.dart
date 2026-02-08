import 'package:flutter/material.dart';

import '../../data/database.dart';
import '../../data/dto/work_dto.dart';
import '../../data/enums/work_status.dart';
import '../../data/repositories/works_repo.dart';
import '../../theme/app_colors.dart';

class AddWishlistDialog extends StatefulWidget {
  final WorkRepository workRepo;
  final WorkRow? work;

  const AddWishlistDialog({super.key, required this.workRepo, this.work});

  @override
  State<AddWishlistDialog> createState() => _AddWishlistDialogState();
}

class _AddWishlistDialogState extends State<AddWishlistDialog> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _opusController = TextEditingController();
  final _keyController = TextEditingController();
  final _movementsController = TextEditingController();

  int? _selectedComposerId;
  List<ComposerRow> _composers = [];

  @override
  void initState() {
    super.initState();
    _loadComposers();
    final w = widget.work;
    if (w != null) {
      _titleController.text = w.title;
      _opusController.text = w.opus ?? '';
      _keyController.text = w.key ?? '';
      _movementsController.text = w.movements ?? '';
      _selectedComposerId = w.composerId;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _opusController.dispose();
    _keyController.dispose();
    _movementsController.dispose();
    super.dispose();
  }

  Future<void> _loadComposers() async {
    final db = widget.workRepo.db;
    final composers = await db.select(db.composers).get();
    setState(() => _composers = composers);
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final dto = WorkDto(
      title: _titleController.text.trim(),
      composerId: _selectedComposerId,
      opus: _opusController.text.trim().isEmpty
          ? null
          : _opusController.text.trim(),
      key: _keyController.text.trim().isEmpty
          ? null
          : _keyController.text.trim(),
      movements: _movementsController.text.trim().isEmpty
          ? null
          : _movementsController.text.trim(),
      status: WorkStatus.wishlist,
    );

    if (widget.work == null) {
      await widget.workRepo.insertWork(dto);
    } else {
      await widget.workRepo.updateWorkById(id: widget.work!.id, dto: dto);
    }

    if (mounted) Navigator.of(context).pop();
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(
        color: AppColors.metalGold,
        fontWeight: FontWeight.w600,
      ),
      filled: true,
      fillColor: AppColors.lightGoldBackground,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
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
            ? (v) => v == null || v.trim().isEmpty ? '$label ist Pflicht' : null
            : null,
        style: const TextStyle(color: Colors.black87),
      ),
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
        widget.work == null ? 'Neues Werk hinzufügen' : 'Werk bearbeiten',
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
              _buildTextField(_opusController, 'Opus'),
              _buildTextField(_keyController, 'Tonart'),
              _buildTextField(_movementsController, 'Sätze'),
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
            widget.work == null ? 'Speichern' : 'Änderungen speichern',
          ),
        ),
      ],
    );
  }
}
