import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as drift;
import '../../services/database_service.dart';

class SparesFormScreen extends StatefulWidget {
  final RejectedSpareEntry? editingEntry;
  final DateTime? initialMonth;

  const SparesFormScreen({Key? key, this.editingEntry, this.initialMonth}) : super(key: key);

  @override
  State<SparesFormScreen> createState() => _SparesFormScreenState();
}

class _SparesFormScreenState extends State<SparesFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _entryId;
  bool _isEditing = false;

  // Controllers
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _quantityController = TextEditingController();

  late DateTime _selectedMonth;

  @override
  void initState() {
    super.initState();
    _isEditing = widget.editingEntry != null;
    _selectedMonth = widget.initialMonth ?? DateTime.now();

    if (_isEditing) {
      final entry = widget.editingEntry!;
      _entryId = entry.id;
      _nameController.text = entry.itemName;
      _descriptionController.text = entry.descriptionOfFaulty;
      _quantityController.text = entry.quantity.toString();
    } else {
      _entryId = const Uuid().v4();
      _quantityController.text = '1';
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  Future<bool> _saveData() async {
    if (!_formKey.currentState!.validate()) return false;

    final int qty = int.tryParse(_quantityController.text) ?? 1;

    if (_isEditing) {
      final updated = RejectedSpareEntry(
        id: _entryId,
        slNo: widget.editingEntry!.slNo,
        itemName: _nameController.text.trim(),
        descriptionOfFaulty: _descriptionController.text.trim(),
        quantity: qty,
        month: widget.editingEntry!.month,
        year: widget.editingEntry!.year,
      );
      await db.updateRejectedSpare(updated);
    } else {
      final entry = RejectedSpareEntriesCompanion(
        id: drift.Value(_entryId),
        itemName: drift.Value(_nameController.text.trim()),
        descriptionOfFaulty: drift.Value(_descriptionController.text.trim()),
        quantity: drift.Value(qty),
        month: drift.Value(_selectedMonth.month),
        year: drift.Value(_selectedMonth.year),
      );
      await db.insertRejectedSpare(entry);
    }

    return true;
  }

  void _clearForm() {
    _nameController.clear();
    _descriptionController.clear();
    _quantityController.text = '1';
    setState(() {
      _entryId = const Uuid().v4();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Spare Entry' : 'Add Spare Entry'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildSectionHeader('Item details'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Item Name',
                          hintText: 'e.g. Compressor Model A',
                        ),
                        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _quantityController,
                        keyboardType: TextInputType.number,
                        decoration: const InputDecoration(labelText: 'Quantity'),
                        validator: (v) {
                          if (v == null || v.isEmpty) return 'Required';
                          final val = int.tryParse(v);
                          if (val == null || val <= 0) return 'Enter a positive integer';
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _descriptionController,
                        maxLines: 3,
                        decoration: const InputDecoration(
                          labelText: 'Description of Fault',
                          hintText: 'e.g. Gas leakage at valve joint, motor burnt out.',
                        ),
                        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Action buttons
              Row(
                children: [
                  if (!_isEditing) ...[
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () async {
                          final saved = await _saveData();
                          if (saved) {
                            _clearForm();
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Spare entry logged! Form reset.')),
                              );
                            }
                          }
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        ),
                        child: const Text('Save & Add Another', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 16),
                  ],
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        final saved = await _saveData();
                        if (saved && mounted) {
                          Navigator.pop(context);
                        }
                      },
                      child: Text(_isEditing ? 'Update Entry' : 'Save Entry'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey),
      ),
    );
  }
}
