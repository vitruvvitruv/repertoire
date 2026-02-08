import 'package:flutter/material.dart';

import '../../data/database.dart';
import '../../data/dto/work_dto.dart';
import '../../data/enums/work_status.dart';
import '../../data/repositories/works_repo.dart';
import '../../theme/app_colors.dart';

class AddActiveListDialog extends StatefulWidget {
  final WorkRepository workRepo;
  final WorkRow? work;

  const AddActiveListDialog({super.key, required this.workRepo, this.work});

  @override
  State<AddActiveListDialog> createState() => _AddActiveListDialogState();
}

class _AddActiveListDialogState extends State<AddActiveListDialog> {
  final _formKey = GlobalKey<FormState>();

  final _titleController = TextEditingController();
  final _opusController = TextEditingController();
  final _keyController = TextEditingController();
  final _movementsController = TextEditingController();
  final _lastPracticedYearController = TextEditingController();

  int? _selectedComposerId;
  List<ComposerRow> _composers = [];
  List<EditionRow> _availableEditions = [];
  Set<int> _selectedEditionIds = {};

  @override
  void initState() {
    super.initState();
    _loadComposers();
    _loadEditions();
    final w = widget.work;
    if (w != null) {
      _titleController.text = w.title;
      _opusController.text = w.opus ?? '';
      _keyController.text = w.key ?? '';
      _movementsController.text = w.movements ?? '';
      _lastPracticedYearController.text = w.lastPracticedYear?.toString() ?? '';
      _selectedComposerId = w.composerId;
      _loadLinkedEditions();
    } else {
      // Default lastPracticedYear to current year for new works
      _lastPracticedYearController.text = DateTime.now().year.toString();
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _opusController.dispose();
    _keyController.dispose();
    _movementsController.dispose();
    _lastPracticedYearController.dispose();
    super.dispose();
  }

  Future<void> _loadComposers() async {
    final db = widget.workRepo.db;
    final composers = await db.select(db.composers).get();
    setState(() => _composers = composers);
  }

  Future<void> _loadEditions() async {
    final db = widget.workRepo.db;
    final editions = await db.select(db.editions).get();
    setState(() => _availableEditions = editions);
  }

  Future<void> _loadLinkedEditions() async {
    if (widget.work == null) return;
    final db = widget.workRepo.db;
    final linkedEditions = await db.watchEditionsForWork(widget.work!.id).first;
    setState(
      () => _selectedEditionIds = linkedEditions.map((e) => e.id).toSet(),
    );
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
      lastPracticedYear: int.tryParse(_lastPracticedYearController.text.trim()),
      status: WorkStatus.active,
    );

    int workId;

    if (widget.work == null) {
      workId = await widget.workRepo.insertWork(dto);
    } else {
      workId = widget.work!.id;
      await widget.workRepo.updateWorkById(id: workId, dto: dto);
    }

    // Update edition links
    await _updateEditionLinks(workId);

    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _updateEditionLinks(int workId) async {
    final db = widget.workRepo.db;

    // Get current editions for this work
    final currentEditions = await db.watchEditionsForWork(workId).first;
    final currentEditionIds = currentEditions.map((e) => e.id).toSet();

    // Remove editions that are no longer selected
    for (final editionId in currentEditionIds) {
      if (!_selectedEditionIds.contains(editionId)) {
        await (db.delete(db.worksEditionsRelation)
              ..where((t) => t.workId.equals(workId))
              ..where((t) => t.editionId.equals(editionId)))
            .go();
      }
    }

    // Add new editions
    for (final editionId in _selectedEditionIds) {
      if (!currentEditionIds.contains(editionId)) {
        await db
            .into(db.worksEditionsRelation)
            .insert(
              WorksEditionsRelationCompanion.insert(
                workId: workId,
                editionId: editionId,
              ),
            );
      }
    }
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

  List<EditionRow> _getAvailableEditionsForComposer() {
    final list = _availableEditions.where((edition) {
      // Only show editions with same composer or no composer (collections)
      return edition.composerId == _selectedComposerId ||
          edition.composerId == null;
    }).toList();

    // Sort alphabetically by title, then by publisher
    list.sort((a, b) {
      final at = a.title.toLowerCase();
      final bt = b.title.toLowerCase();
      final c = at.compareTo(bt);
      if (c != 0) return c;
      return a.publisher.toLowerCase().compareTo(b.publisher.toLowerCase());
    });

    return list;
  }

  void _showEditionSelectionSheet() {
    final availableEditions = _getAvailableEditionsForComposer();

    if (availableEditions.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Keine Ausgaben für diesen Komponisten verfügbar'),
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setModalState) => Container(
          color: AppColors.lightGoldBackground,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Ausgaben auswählen',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.metalGold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: availableEditions.length,
                  itemBuilder: (context, index) {
                    final edition = availableEditions[index];
                    final isSelected = _selectedEditionIds.contains(edition.id);
                    return CheckboxListTile(
                      title: Text('${edition.title} (${edition.publisher})'),
                      value: isSelected,
                      onChanged: (_) {
                        setModalState(() {
                          setState(() {
                            if (isSelected) {
                              _selectedEditionIds.remove(edition.id);
                            } else {
                              _selectedEditionIds.add(edition.id);
                            }
                          });
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEditionManagementButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.metalGold,
            foregroundColor: Colors.white,
          ),
          icon: const Icon(Icons.add),
          label: const Text('Ausgabe hinzufügen/entfernen'),
          onPressed: _showEditionSelectionSheet,
        ),
      ),
    );
  }

  Widget _buildSelectedEditionsDisplay() {
    final selectedEditions = _availableEditions
        .where((e) => _selectedEditionIds.contains(e.id))
        .toList();

    if (selectedEditions.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text(
          'Keine Ausgaben ausgewählt',
          style: TextStyle(
            color: Colors.grey[600],
            fontStyle: FontStyle.italic,
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 6),
          child: Text(
            'Ausgaben',
            style: TextStyle(
              color: AppColors.metalGold,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ...selectedEditions.map((edition) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '${edition.title} (${edition.publisher})',
                    style: const TextStyle(color: Colors.black87),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ],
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
              _buildTextField(
                _lastPracticedYearController,
                'Zuletzt geübt (Jahr)',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),
              _buildSelectedEditionsDisplay(),
              const SizedBox(height: 12),
              _buildEditionManagementButton(),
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
