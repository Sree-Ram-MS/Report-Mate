import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'package:drift/drift.dart' as drift;
import '../../services/database_service.dart';

class ComplaintFormScreen extends StatefulWidget {
  final ComplaintEntry? editingEntry;
  final DateTime? initialMonth;

  const ComplaintFormScreen({Key? key, this.editingEntry, this.initialMonth}) : super(key: key);

  @override
  State<ComplaintFormScreen> createState() => _ComplaintFormScreenState();
}

class _ComplaintFormScreenState extends State<ComplaintFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late String _entryId;
  bool _isEditing = false;

  // Controllers
  final _receivedDateController = TextEditingController();
  final _solvedDateController = TextEditingController();
  final _invDateController = TextEditingController();

  final _complaintNoController = TextEditingController();
  final _attendedByController = TextEditingController();
  final _productCodeController = TextEditingController();
  final _chineseSlController = TextEditingController();
  final _warrantyController = TextEditingController();
  final _timesController = TextEditingController();
  final _dealerController = TextEditingController();
  final _stateController = TextEditingController();
  final _locationController = TextEditingController();
  final _problemController = TextEditingController();
  final _partsController = TextEditingController();
  final _costController = TextEditingController();
  final _chargeController = TextEditingController();
  final _receiptNoController = TextEditingController();
  final _runHoursController = TextEditingController();
  final _receivedTimeController = TextEditingController();
  final _solvedTimeController = TextEditingController();
  final _mobileController = TextEditingController();
  final _remarksController = TextEditingController();

  DateTime _receivedDate = DateTime.now();
  DateTime? _solvedDate;
  DateTime? _invDate;
  bool _repeatedComplaint = false;
  String _selectedCategory = 'POC';

  @override
  void initState() {
    super.initState();
    _isEditing = widget.editingEntry != null;

    if (_isEditing) {
      final entry = widget.editingEntry!;
      _entryId = entry.id;
      _receivedDate = entry.complaintReceivedDate;
      _solvedDate = entry.complaintSolvedDate;
      _invDate = entry.invDate;

      _complaintNoController.text = entry.complaintNo;
      _attendedByController.text = entry.attendedBy;
      
      // Parse category and product code custom text
      final rawProductCode = entry.productCode;
      bool parsed = false;
      for (final cat in ['POC', 'MINI', 'CURE/INTELI', 'CPAP/BIPAP', 'OTHERS']) {
        if (rawProductCode.startsWith('$cat - ')) {
          _selectedCategory = cat;
          _productCodeController.text = rawProductCode.substring(cat.length + 3);
          parsed = true;
          break;
        } else if (rawProductCode == cat) {
          _selectedCategory = cat;
          _productCodeController.text = '';
          parsed = true;
          break;
        }
      }
      if (!parsed) {
        final upper = rawProductCode.toUpperCase();
        if (upper.contains('POC')) {
          _selectedCategory = 'POC';
        } else if (upper.contains('MINI')) {
          _selectedCategory = 'MINI';
        } else if (upper.contains('CURE') || upper.contains('INTELI')) {
          _selectedCategory = 'CURE/INTELI';
        } else if (upper.contains('CPAP') || upper.contains('BIPAP')) {
          _selectedCategory = 'CPAP/BIPAP';
        } else {
          _selectedCategory = 'OTHERS';
        }
        _productCodeController.text = rawProductCode;
      }
      _chineseSlController.text = entry.chineseSLNo ?? '';
      _warrantyController.text = entry.warrantyDetails ?? '';
      _repeatedComplaint = entry.repeatedComplaint;
      _timesController.text = entry.noOfTimes?.toString() ?? '';
      _dealerController.text = entry.dealerName;
      _stateController.text = entry.state;
      _locationController.text = entry.location;
      _problemController.text = entry.problemObserved;
      _partsController.text = entry.partsReplaced ?? '';
      _remarksController.text = entry.remarks ?? '';
      _costController.text = entry.serviceCostSpent?.toString() ?? '';
      _chargeController.text = entry.serviceChargeReceived?.toString() ?? '';
      _receiptNoController.text = entry.receiptNoInvNo ?? '';
      _runHoursController.text = entry.totalMachineRunHours?.toString() ?? '';
      _receivedTimeController.text = entry.complaintReceivedTime ?? '';
      _solvedTimeController.text = entry.complaintSolvedTime ?? '';
      _mobileController.text = entry.customerMobile ?? '';
    } else {
      _entryId = const Uuid().v4();
      if (widget.initialMonth != null) {
        final today = DateTime.now();
        _receivedDate = DateTime(widget.initialMonth!.year, widget.initialMonth!.month, today.day);
      }
      _timesController.text = '0';
      _costController.text = '0';
      _chargeController.text = '0';
      _runHoursController.text = '0';
    }

    _receivedDateController.text = DateFormat('yyyy-MM-dd').format(_receivedDate);
    if (_solvedDate != null) {
      _solvedDateController.text = DateFormat('yyyy-MM-dd').format(_solvedDate!);
    }
    if (_invDate != null) {
      _invDateController.text = DateFormat('yyyy-MM-dd').format(_invDate!);
    }
  }

  @override
  void dispose() {
    _receivedDateController.dispose();
    _solvedDateController.dispose();
    _invDateController.dispose();
    _complaintNoController.dispose();
    _attendedByController.dispose();
    _productCodeController.dispose();
    _chineseSlController.dispose();
    _warrantyController.dispose();
    _timesController.dispose();
    _dealerController.dispose();
    _stateController.dispose();
    _locationController.dispose();
    _problemController.dispose();
    _partsController.dispose();
    _costController.dispose();
    _chargeController.dispose();
    _receiptNoController.dispose();
    _runHoursController.dispose();
    _receivedTimeController.dispose();
    _solvedTimeController.dispose();
    _mobileController.dispose();
    _remarksController.dispose();
    super.dispose();
  }

  Future<void> _pickDate(String type) async {
    DateTime initial = DateTime.now();
    if (type == 'received') initial = _receivedDate;
    if (type == 'solved' && _solvedDate != null) initial = _solvedDate!;
    if (type == 'inv' && _invDate != null) initial = _invDate!;

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        if (type == 'received') {
          _receivedDate = picked;
          _receivedDateController.text = DateFormat('yyyy-MM-dd').format(picked);
        } else if (type == 'solved') {
          _solvedDate = picked;
          _solvedDateController.text = DateFormat('yyyy-MM-dd').format(picked);
        } else if (type == 'inv') {
          _invDate = picked;
          _invDateController.text = DateFormat('yyyy-MM-dd').format(picked);
        }
      });
    }
  }

  Future<void> _pickTime(String type) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null && mounted) {
      final formatted = picked.format(context);
      setState(() {
        if (type == 'received') {
          _receivedTimeController.text = formatted;
        } else {
          _solvedTimeController.text = formatted;
        }
      });
    }
  }

  Future<bool> _saveData() async {
    if (!_formKey.currentState!.validate()) return false;

    final int? times = int.tryParse(_timesController.text);
    final double? cost = double.tryParse(_costController.text);
    final double? charge = double.tryParse(_chargeController.text);
    final double? runHours = double.tryParse(_runHoursController.text);

    final String customCode = _productCodeController.text.trim();
    final String finalProductCode = customCode.isNotEmpty ? '$_selectedCategory - $customCode' : _selectedCategory;

    if (_isEditing) {
      final updated = ComplaintEntry(
        id: _entryId,
        slNo: widget.editingEntry!.slNo,
        complaintReceivedDate: _receivedDate,
        complaintNo: _complaintNoController.text.trim(),
        attendedBy: _attendedByController.text.trim(),
        productCode: finalProductCode,
        chineseSLNo: _chineseSlController.text.trim().isNotEmpty ? _chineseSlController.text.trim() : null,
        warrantyDetails: _warrantyController.text.trim().isNotEmpty ? _warrantyController.text.trim() : null,
        repeatedComplaint: _repeatedComplaint,
        noOfTimes: times,
        dealerName: _dealerController.text.trim(),
        state: _stateController.text.trim(),
        location: _locationController.text.trim(),
        problemObserved: _problemController.text.trim(),
        partsReplaced: _partsController.text.trim().isNotEmpty ? _partsController.text.trim() : null,
        remarks: _remarksController.text.trim().isNotEmpty ? _remarksController.text.trim() : null,
        serviceCostSpent: cost,
        serviceChargeReceived: charge,
        invDate: _invDate,
        receiptNoInvNo: _receiptNoController.text.trim().isNotEmpty ? _receiptNoController.text.trim() : null,
        totalMachineRunHours: runHours,
        complaintSolvedDate: _solvedDate,
        complaintReceivedTime: _receivedTimeController.text.trim().isNotEmpty ? _receivedTimeController.text.trim() : null,
        complaintSolvedTime: _solvedTimeController.text.trim().isNotEmpty ? _solvedTimeController.text.trim() : null,
        customerMobile: _mobileController.text.trim().isNotEmpty ? _mobileController.text.trim() : null,
        month: _receivedDate.month,
        year: _receivedDate.year,
      );
      await db.updateComplaint(updated);
    } else {
      final entry = ComplaintEntriesCompanion(
        id: drift.Value(_entryId),
        complaintReceivedDate: drift.Value(_receivedDate),
        complaintNo: drift.Value(_complaintNoController.text.trim()),
        attendedBy: drift.Value(_attendedByController.text.trim()),
        productCode: drift.Value(finalProductCode),
        chineseSLNo: drift.Value(_chineseSlController.text.trim().isNotEmpty ? _chineseSlController.text.trim() : null),
        warrantyDetails: drift.Value(_warrantyController.text.trim().isNotEmpty ? _warrantyController.text.trim() : null),
        repeatedComplaint: drift.Value(_repeatedComplaint),
        noOfTimes: drift.Value(times),
        dealerName: drift.Value(_dealerController.text.trim()),
        state: drift.Value(_stateController.text.trim()),
        location: drift.Value(_locationController.text.trim()),
        problemObserved: drift.Value(_problemController.text.trim()),
        partsReplaced: drift.Value(_partsController.text.trim().isNotEmpty ? _partsController.text.trim() : null),
        remarks: drift.Value(_remarksController.text.trim().isNotEmpty ? _remarksController.text.trim() : null),
        serviceCostSpent: drift.Value(cost),
        serviceChargeReceived: drift.Value(charge),
        invDate: drift.Value(_invDate),
        receiptNoInvNo: drift.Value(_receiptNoController.text.trim().isNotEmpty ? _receiptNoController.text.trim() : null),
        totalMachineRunHours: drift.Value(runHours),
        complaintSolvedDate: drift.Value(_solvedDate),
        complaintReceivedTime: drift.Value(_receivedTimeController.text.trim().isNotEmpty ? _receivedTimeController.text.trim() : null),
        complaintSolvedTime: drift.Value(_solvedTimeController.text.trim().isNotEmpty ? _solvedTimeController.text.trim() : null),
        customerMobile: drift.Value(_mobileController.text.trim().isNotEmpty ? _mobileController.text.trim() : null),
        month: drift.Value(_receivedDate.month),
        year: drift.Value(_receivedDate.year),
      );
      await db.insertComplaint(entry);
    }

    return true;
  }

  void _clearFormKeepDate() {
    _complaintNoController.clear();
    _attendedByController.clear();
    _productCodeController.clear();
    _chineseSlController.clear();
    _warrantyController.clear();
    _timesController.text = '0';
    _dealerController.clear();
    _stateController.clear();
    _locationController.clear();
    _problemController.clear();
    _partsController.clear();
    _remarksController.clear();
    _costController.text = '0';
    _chargeController.text = '0';
    _receiptNoController.clear();
    _runHoursController.text = '0';
    _receivedTimeController.clear();
    _solvedTimeController.clear();
    _mobileController.clear();
    _solvedDateController.clear();
    _invDateController.clear();

    setState(() {
      _entryId = const Uuid().v4();
      _solvedDate = null;
      _invDate = null;
      _repeatedComplaint = false;
      _selectedCategory = 'POC';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Complaint Ticket' : 'Add Complaint Ticket'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Card 1: Ticket Details
              _buildSectionHeader('1. Ticket Details'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _receivedDateController,
                              readOnly: true,
                              decoration: const InputDecoration(labelText: 'Received Date', suffixIcon: Icon(Icons.calendar_today)),
                              onTap: () => _pickDate('received'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _receivedTimeController,
                              readOnly: true,
                              decoration: const InputDecoration(labelText: 'Received Time', suffixIcon: Icon(Icons.access_time)),
                              onTap: () => _pickTime('received'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _complaintNoController,
                        decoration: const InputDecoration(labelText: 'Complaint Reference Number'),
                        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _attendedByController,
                        decoration: const InputDecoration(labelText: 'Attended By (Technician Name)'),
                        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Card 2: Product & Customer Info
              _buildSectionHeader('2. Product & Customer Details'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      DropdownButtonFormField<String>(
                        value: _selectedCategory,
                        decoration: const InputDecoration(labelText: 'Product Category'),
                        items: ['POC', 'MINI', 'CURE/INTELI', 'CPAP/BIPAP', 'OTHERS']
                            .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                            .toList(),
                        onChanged: (val) {
                          if (val != null) {
                            setState(() => _selectedCategory = val);
                          }
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _productCodeController,
                        decoration: const InputDecoration(labelText: 'Product Code / Model (Opt)'),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _chineseSlController,
                              decoration: const InputDecoration(labelText: 'Chinese Serial No (Opt)'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _warrantyController,
                              decoration: const InputDecoration(labelText: 'Warranty Details (Opt)'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _mobileController,
                              keyboardType: TextInputType.phone,
                              decoration: const InputDecoration(labelText: 'Customer Mobile (Opt)'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _runHoursController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'Total Run Hours (Opt)'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SwitchListTile(
                        title: const Text('Repeated Complaint?'),
                        contentPadding: EdgeInsets.zero,
                        value: _repeatedComplaint,
                        onChanged: (val) {
                          setState(() {
                            _repeatedComplaint = val;
                          });
                        },
                      ),
                      if (_repeatedComplaint) ...[
                        const Divider(),
                        TextFormField(
                          controller: _timesController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(labelText: 'Number of Times Repeated'),
                          validator: (v) {
                            if (v == null || v.isEmpty) return 'Required if repeated';
                            if (int.tryParse(v) == null) return 'Enter integer';
                            return null;
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Card 3: Dealer & Location
              _buildSectionHeader('3. Dealer & State Location'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _dealerController,
                        decoration: const InputDecoration(labelText: 'Dealer Name'),
                        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _stateController,
                              decoration: const InputDecoration(labelText: 'State (e.g. Karnataka)'),
                              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _locationController,
                              decoration: const InputDecoration(labelText: 'City / Location'),
                              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Card 4: Problem & Resolution
              _buildSectionHeader('4. Resolution details'),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _problemController,
                        decoration: const InputDecoration(labelText: 'Problem Observed'),
                        validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _partsController,
                        decoration: const InputDecoration(labelText: 'Parts Replaced (Opt)'),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _solvedDateController,
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: 'Solved Date (Opt)',
                                suffixIcon: const Icon(Icons.calendar_today),
                                suffix: _solvedDate != null
                                    ? InkWell(
                                        onTap: () {
                                          setState(() {
                                            _solvedDate = null;
                                            _solvedDateController.clear();
                                          });
                                        },
                                        child: const Icon(Icons.clear, size: 16, color: Colors.grey),
                                      )
                                    : null,
                              ),
                              onTap: () => _pickDate('solved'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _solvedTimeController,
                              readOnly: true,
                              decoration: const InputDecoration(labelText: 'Solved Time (Opt)', suffixIcon: Icon(Icons.access_time)),
                              onTap: () => _pickTime('solved'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _costController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'Cost Spent (₹)'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _chargeController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'Charge Received (₹)'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _invDateController,
                              readOnly: true,
                              decoration: InputDecoration(
                                labelText: 'Invoice Date (Opt)',
                                suffixIcon: const Icon(Icons.calendar_today),
                                suffix: _invDate != null
                                    ? InkWell(
                                        onTap: () {
                                          setState(() {
                                            _invDate = null;
                                            _invDateController.clear();
                                          });
                                        },
                                        child: const Icon(Icons.clear, size: 16, color: Colors.grey),
                                      )
                                    : null,
                              ),
                              onTap: () => _pickDate('inv'),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextFormField(
                              controller: _receiptNoController,
                              decoration: const InputDecoration(labelText: 'Invoice / Receipt No'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _remarksController,
                        maxLines: 2,
                        decoration: const InputDecoration(labelText: 'Remarks / Comments'),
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
                            _clearFormKeepDate();
                            if (mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Complaint log saved! Form reset.')),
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
                      child: Text(_isEditing ? 'Update Ticket' : 'Save Ticket'),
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
