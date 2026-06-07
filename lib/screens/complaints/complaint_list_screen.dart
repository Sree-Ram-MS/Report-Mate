import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../../services/database_service.dart';
import '../../services/excel_export_service.dart';
import '../../widgets/month_picker.dart';

class ComplaintListScreen extends StatefulWidget {
  final DateTime initialMonth;

  const ComplaintListScreen({Key? key, required this.initialMonth}) : super(key: key);

  @override
  State<ComplaintListScreen> createState() => _ComplaintListScreenState();
}

class _ComplaintListScreenState extends State<ComplaintListScreen> {
  late DateTime _selectedMonth;
  List<ComplaintEntry> _entries = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedMonth = widget.initialMonth;
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    setState(() => _isLoading = true);
    final list = await db.getComplaints(_selectedMonth.month, _selectedMonth.year);
    setState(() {
      _entries = list;
      _isLoading = false;
    });
  }

  Future<void> _pickMonth() async {
    final picked = await showMonthPicker(context, _selectedMonth);
    if (picked != null) {
      setState(() {
        _selectedMonth = picked;
      });
      _loadEntries();
    }
  }

  Future<void> _deleteEntry(String id) async {
    await db.deleteComplaint(id);
    _loadEntries();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Complaint entry deleted.')),
      );
    }
  }

  Future<void> _exportReport() async {
    if (_entries.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No entries to export for this month.')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final excelPath = await ExcelExportService.exportComplaints(
        entries: _entries,
        month: _selectedMonth.month,
        year: _selectedMonth.year,
      );

      setState(() => _isLoading = false);

      if (!mounted) return;
      await Share.shareXFiles([XFile(excelPath)], text: 'Complaints Database for ${DateFormat('MMMM yyyy').format(_selectedMonth)}');
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to export: $e'), backgroundColor: Colors.redAccent),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final monthStr = DateFormat('MMMM yyyy').format(_selectedMonth);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Complaints Database'),
            Text(
              monthStr,
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.primary, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month),
            onPressed: _pickMonth,
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _entries.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.assignment_late, size: 64, color: Colors.grey.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text(
                        'No complaints recorded for $monthStr.',
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text('Add Complaint Ticket'),
                        onPressed: () async {
                          await Navigator.pushNamed(context, '/complaints/form', arguments: {'month': _selectedMonth});
                          _loadEntries();
                        },
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 80),
                  itemCount: _entries.length,
                  itemBuilder: (context, index) {
                    final entry = _entries[index];
                    final dateStr = DateFormat('dd MMM').format(entry.complaintReceivedDate);
                    
                    return Dismissible(
                      key: Key(entry.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.redAccent,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Icons.delete, color: Colors.white),
                      ),
                      confirmDismiss: (direction) async {
                        return await showDialog<bool>(
                          context: context,
                          builder: (context) => AlertDialog(
                            title: const Text('Delete Entry'),
                            content: const Text('Are you sure you want to delete this complaint record?'),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
                              ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
                            ],
                          ),
                        );
                      },
                      onDismissed: (_) => _deleteEntry(entry.id),
                      child: Card(
                        margin: const EdgeInsets.symmetric(vertical: 6),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          leading: CircleAvatar(
                            backgroundColor: theme.colorScheme.primary.withOpacity(0.1),
                            foregroundColor: theme.colorScheme.primary,
                            child: Text(dateStr, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                          ),
                          title: Text(
                            'Ticket: ${entry.complaintNo}',
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Customer Mobile: ${entry.customerMobile ?? 'N/A'}'),
                              Text('State: ${entry.state} | Location: ${entry.location}'),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: entry.complaintSolvedDate != null ? Colors.green.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      entry.complaintSolvedDate != null ? 'Resolved' : 'Pending',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: entry.complaintSolvedDate != null ? Colors.green : Colors.orange,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Product: ${entry.productCode}',
                                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, size: 20),
                                onPressed: () async {
                                  await Navigator.pushNamed(context, '/complaints/form', arguments: {'entry': entry});
                                  _loadEntries();
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (_entries.isNotEmpty) ...[
            FloatingActionButton.extended(
              heroTag: 'export_complaints',
              backgroundColor: theme.colorScheme.secondary,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.share),
              label: const Text('Export Excel'),
              onPressed: _exportReport,
            ),
            const SizedBox(height: 12),
          ],
          FloatingActionButton(
            heroTag: 'add_complaint',
            child: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.pushNamed(context, '/complaints/form', arguments: {'month': _selectedMonth});
              _loadEntries();
            },
          ),
        ],
      ),
    );
  }
}
