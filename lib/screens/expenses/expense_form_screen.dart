import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'package:drift/drift.dart' as drift;
import '../../services/database_service.dart';

class ExpenseFormScreen extends StatefulWidget {
  final ExpenseEntry? editingEntry;
  final DateTime? initialMonth;

  const ExpenseFormScreen({Key? key, this.editingEntry, this.initialMonth}) : super(key: key);

  @override
  State<ExpenseFormScreen> createState() => _ExpenseFormScreenState();
}

class _ExpenseFormScreenState extends State<ExpenseFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _entryId;
  bool _isEditing = false;

  // Controllers
  final _dateController = TextEditingController();
  final _placeController = TextEditingController();
  final _fromController = TextEditingController();
  final _toController = TextEditingController();
  final _customerController = TextEditingController();
  final _dealerController = TextEditingController();
  final _distanceController = TextEditingController();
  final _trainBusController = TextEditingController();
  final _autoCabController = TextEditingController();
  final _hotelController = TextEditingController();
  final _foodController = TextEditingController();
  final _miscController = TextEditingController();
  final _comptController = TextEditingController();
  final _machineSlController = TextEditingController();
  final _remarksController = TextEditingController();

  DateTime _selectedDate = DateTime.now();
  String _modeOfTravel = 'Car';
  double _totalAmount = 0.0;
  List<String> _attachmentPaths = [];

  final List<String> _travelModes = ['Car', 'Train', 'Bus', 'Auto', 'Cab'];
  final _imagePicker = ImagePicker();

  @override
  void initState() {
    super.initState();
    
    _isEditing = widget.editingEntry != null;
    if (_isEditing) {
      final entry = widget.editingEntry!;
      _entryId = entry.id;
      _selectedDate = entry.date;
      _placeController.text = entry.workedPlace;
      _fromController.text = entry.fromPlace;
      _toController.text = entry.toPlace;
      _customerController.text = entry.customerName;
      _dealerController.text = entry.dealerDistName;
      _modeOfTravel = entry.modeOfTravel;
      _distanceController.text = entry.finalDistanceKm.toString();
      _trainBusController.text = entry.trainBus?.toString() ?? '';
      _autoCabController.text = entry.autoCab?.toString() ?? '';
      _hotelController.text = entry.hotelBill?.toString() ?? '';
      _foodController.text = entry.foodExpense?.toString() ?? '';
      _miscController.text = entry.miscExpenses?.toString() ?? '';
      _comptController.text = entry.compt ?? '';
      _machineSlController.text = entry.machineSlNo ?? '';
      _remarksController.text = entry.remarks ?? '';
      _totalAmount = entry.amount;
      
      if (entry.attachments != null && entry.attachments!.trim().isNotEmpty) {
        _attachmentPaths = entry.attachments!.split(',').where((p) => p.trim().isNotEmpty).toList();
      }
    } else {
      _entryId = const Uuid().v4();
      if (widget.initialMonth != null) {
        // Match today's day but selected month/year
        final today = DateTime.now();
        _selectedDate = DateTime(_selectedMonthYear().year, _selectedMonthYear().month, today.day);
      }
      _distanceController.text = '0.0';
      _trainBusController.text = '0';
      _autoCabController.text = '0';
      _hotelController.text = '0';
      _foodController.text = '0';
      _miscController.text = '0';
    }

    _dateController.text = DateFormat('yyyy-MM-dd').format(_selectedDate);

    // Setup auto-sum listeners
    _trainBusController.addListener(_recalculateSum);
    _autoCabController.addListener(_recalculateSum);
    _hotelController.addListener(_recalculateSum);
    _foodController.addListener(_recalculateSum);
    _miscController.addListener(_recalculateSum);
  }

  @override
  void dispose() {
    _dateController.dispose();
    _placeController.dispose();
    _fromController.dispose();
    _toController.dispose();
    _customerController.dispose();
    _dealerController.dispose();
    _distanceController.dispose();
    _trainBusController.dispose();
    _autoCabController.dispose();
    _hotelController.dispose();
    _foodController.dispose();
    _miscController.dispose();
    _comptController.dispose();
    _machineSlController.dispose();
    _remarksController.dispose();
    super.dispose();
  }

  DateTime _selectedMonthYear() {
    return widget.initialMonth ?? DateTime.now();
  }

  void _recalculateSum() {
    final double trainBus = double.tryParse(_trainBusController.text) ?? 0.0;
    final double autoCab = double.tryParse(_autoCabController.text) ?? 0.0;
    final double hotel = double.tryParse(_hotelController.text) ?? 0.0;
    final double food = double.tryParse(_foodController.text) ?? 0.0;
    final double misc = double.tryParse(_miscController.text) ?? 0.0;

    setState(() {
      _totalAmount = trainBus + autoCab + hotel + food + misc;
    });
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _dateController.text = DateFormat('yyyy-MM-dd').format(picked);
      });
    }
  }

  Future<String> _copyFileToAppDirectory(File srcFile) async {
    final appDir = await getApplicationDocumentsDirectory();
    final destDir = Directory(p.join(appDir.path, 'attachments', _entryId));
    if (!await destDir.exists()) {
      await destDir.create(recursive: true);
    }
    
    final filename = '${DateTime.now().millisecondsSinceEpoch}_${p.basename(srcFile.path)}';
    final destPath = p.join(destDir.path, filename);
    await srcFile.copy(destPath);
    return destPath;
  }

  Future<void> _addPhoto(ImageSource source) async {
    try {
      final picked = await _imagePicker.pickImage(source: source, imageQuality: 85);
      if (picked != null) {
        final copiedPath = await _copyFileToAppDirectory(File(picked.path));
        setState(() {
          _attachmentPaths.add(copiedPath);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add photo: $e')),
      );
    }
  }

  Future<void> _addFile() async {
    try {
      final result = await FilePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
      );
      if (result != null && result.files.single.path != null) {
        final copiedPath = await _copyFileToAppDirectory(File(result.files.single.path!));
        setState(() {
          _attachmentPaths.add(copiedPath);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add file: $e')),
      );
    }
  }

  void _removeAttachment(int index) async {
    final path = _attachmentPaths[index];
    try {
      final file = File(path);
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {}
    
    setState(() {
      _attachmentPaths.removeAt(index);
    });
  }

  Future<bool> _saveData() async {
    if (!_formKey.currentState!.validate()) return false;

    final double distance = double.tryParse(_distanceController.text) ?? 0.0;
    final double? trainBus = double.tryParse(_trainBusController.text);
    final double? autoCab = double.tryParse(_autoCabController.text);
    final double? hotel = double.tryParse(_hotelController.text);
    final double? food = double.tryParse(_foodController.text);
    final double? misc = double.tryParse(_miscController.text);

    final attachmentsString = _attachmentPaths.join(',');

    if (_isEditing) {
      final updated = ExpenseEntry(
        id: _entryId,
        date: _selectedDate,
        workedPlace: _placeController.text.trim(),
        fromPlace: _fromController.text.trim(),
        toPlace: _toController.text.trim(),
        customerName: _customerController.text.trim(),
        dealerDistName: _dealerController.text.trim(),
        modeOfTravel: _modeOfTravel,
        finalDistanceKm: distance,
        trainBus: trainBus,
        autoCab: autoCab,
        hotelBill: hotel,
        foodExpense: food,
        miscExpenses: misc,
        compt: _comptController.text.trim().isNotEmpty ? _comptController.text.trim() : null,
        machineSlNo: _machineSlController.text.trim().isNotEmpty ? _machineSlController.text.trim() : null,
        amount: _totalAmount,
        remarks: _remarksController.text.trim().isNotEmpty ? _remarksController.text.trim() : null,
        month: _selectedDate.month,
        year: _selectedDate.year,
        attachments: attachmentsString.isNotEmpty ? attachmentsString : null,
      );
      await db.updateExpense(updated);
    } else {
      final entry = ExpenseEntriesCompanion(
        id: drift.Value(_entryId),
        date: drift.Value(_selectedDate),
        workedPlace: drift.Value(_placeController.text.trim()),
        fromPlace: drift.Value(_fromController.text.trim()),
        toPlace: drift.Value(_toController.text.trim()),
        customerName: drift.Value(_customerController.text.trim()),
        dealerDistName: drift.Value(_dealerController.text.trim()),
        modeOfTravel: drift.Value(_modeOfTravel),
        finalDistanceKm: drift.Value(distance),
        trainBus: drift.Value(trainBus),
        autoCab: drift.Value(autoCab),
        hotelBill: drift.Value(hotel),
        foodExpense: drift.Value(food),
        miscExpenses: drift.Value(misc),
        compt: drift.Value(_comptController.text.trim().isNotEmpty ? _comptController.text.trim() : null),
        machineSlNo: drift.Value(_machineSlController.text.trim().isNotEmpty ? _machineSlController.text.trim() : null),
        amount: drift.Value(_totalAmount),
        remarks: drift.Value(_remarksController.text.trim().isNotEmpty ? _remarksController.text.trim() : null),
        month: drift.Value(_selectedDate.month),
        year: drift.Value(_selectedDate.year),
        attachments: drift.Value(attachmentsString.isNotEmpty ? attachmentsString : null),
      );
      await db.insertExpense(entry);
    }

    return true;
  }

  void _clearFormKeepDate() {
    _placeController.clear();
    _fromController.clear();
    _toController.clear();
    _customerController.clear();
    _dealerController.clear();
    _distanceController.text = '0.0';
    _trainBusController.text = '0';
    _autoCabController.text = '0';
    _hotelController.text = '0';
    _foodController.text = '0';
    _miscController.text = '0';
    _comptController.clear();
    _machineSlController.clear();
    _remarksController.clear();
    setState(() {
      _entryId = const Uuid().v4(); // Reset UUID for new entry
      _attachmentPaths = [];
      _totalAmount = 0.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Expense Entry' : 'Add Expense Entry'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- Date & Travel Card ---
              _buildSectionHeader('Log Details'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _dateController,
                        readOnly: true,
                        decoration: const InputDecoration(
                          labelText: 'Date',
                          suffixIcon: Icon(Icons.calendar_today),
                        ),
                        onTap: _pickDate,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: DropdownButtonFormField<String>(
                              value: _modeOfTravel,
                              decoration: const InputDecoration(labelText: 'Mode of Travel'),
                              items: _travelModes
                                  .map((mode) => DropdownMenuItem(value: mode, child: Text(mode)))
                                  .toList(),
                              onChanged: (val) {
                                if (val != null) setState(() => _modeOfTravel = val);
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _distanceController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'Distance (km)'),
                              validator: (v) {
                                if (v == null || v.isEmpty) return 'Required';
                                if (double.tryParse(v) == null) return 'Invalid number';
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // --- Location & Reference Card ---
              _buildSectionHeader('Trip Details'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _fromController,
                              decoration: const InputDecoration(labelText: 'From Location'),
                              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _toController,
                              decoration: const InputDecoration(labelText: 'To Location'),
                              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _placeController,
                        decoration: const InputDecoration(labelText: 'Worked Place / City'),
                        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _customerController,
                        decoration: const InputDecoration(labelText: 'Customer Name'),
                        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _dealerController,
                        decoration: const InputDecoration(labelText: 'Dealer/Distributor Name'),
                        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _comptController,
                              decoration: const InputDecoration(labelText: 'Complaint Ref No (Opt)'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _machineSlController,
                              decoration: const InputDecoration(labelText: 'Machine Serial No (Opt)'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // --- Monetary Expenses Card ---
              _buildSectionHeader('Expenses Breakdown'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _trainBusController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'Train/Bus Fare (₹)'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _autoCabController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'Auto/Cab Fare (₹)'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _hotelController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'Hotel Lodging Bill (₹)'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _foodController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'Food Expense (₹)'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _miscController,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: const InputDecoration(labelText: 'Miscellaneous Expenses (₹)'),
                      ),
                      const SizedBox(height: 16),
                      const Divider(),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('Total Amount:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text(
                            '₹${_totalAmount.toStringAsFixed(2)}',
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // --- Attachments Card ---
              _buildSectionHeader('Attachments & Bills (Receipts/PDFs)'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(backgroundColor: theme.colorScheme.secondary.withOpacity(0.1), foregroundColor: theme.colorScheme.secondary),
                            icon: const Icon(Icons.camera_alt),
                            label: const Text('Camera'),
                            onPressed: () => _addPhoto(ImageSource.camera),
                          ),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(backgroundColor: theme.colorScheme.secondary.withOpacity(0.1), foregroundColor: theme.colorScheme.secondary),
                            icon: const Icon(Icons.photo_library),
                            label: const Text('Gallery'),
                            onPressed: () => _addPhoto(ImageSource.gallery),
                          ),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(backgroundColor: theme.colorScheme.secondary.withOpacity(0.1), foregroundColor: theme.colorScheme.secondary),
                            icon: const Icon(Icons.picture_as_pdf),
                            label: const Text('PDF / File'),
                            onPressed: _addFile,
                          ),
                        ],
                      ),
                      if (_attachmentPaths.isNotEmpty) ...[
                        const SizedBox(height: 16),
                        const Text('Attached files:', style: TextStyle(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 100,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: _attachmentPaths.length,
                            itemBuilder: (context, index) {
                              final path = _attachmentPaths[index];
                              final isImage = path.endsWith('.jpg') || path.endsWith('.jpeg') || path.endsWith('.png');
                              
                              return Stack(
                                children: [
                                  Container(
                                    width: 90,
                                    height: 90,
                                    margin: const EdgeInsets.only(right: 12),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: Colors.grey.withOpacity(0.3)),
                                    ),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(11),
                                      child: isImage
                                          ? Image.file(File(path), fit: BoxFit.cover)
                                          : const Center(child: Icon(Icons.picture_as_pdf, size: 36, color: Colors.red)),
                                    ),
                                  ),
                                  Positioned(
                                    right: 4,
                                    top: -4,
                                    child: CircleAvatar(
                                      radius: 12,
                                      backgroundColor: Colors.redAccent,
                                      child: IconButton(
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                        icon: const Icon(Icons.close, size: 12, color: Colors.white),
                                        onPressed: () => _removeAttachment(index),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Remarks Form Field
              TextFormField(
                controller: _remarksController,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Remarks / Extra details'),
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
                            _clearFormKeepDate();
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Expense entry saved! Form reset.')),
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
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Colors.grey),
      ),
    );
  }
}
