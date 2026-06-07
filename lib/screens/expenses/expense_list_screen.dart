import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../../services/database_service.dart';
import '../../services/excel_export_service.dart';
import '../../services/zip_service.dart';
import '../../services/settings_service.dart';
import '../../widgets/month_picker.dart';

class ExpenseListScreen extends StatefulWidget {
  final DateTime initialMonth;

  const ExpenseListScreen({Key? key, required this.initialMonth}) : super(key: key);

  @override
  State<ExpenseListScreen> createState() => _ExpenseListScreenState();
}

class _ExpenseListScreenState extends State<ExpenseListScreen> {
  late DateTime _selectedMonth;
  List<ExpenseEntry> _entries = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedMonth = widget.initialMonth;
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    setState(() => _isLoading = true);
    final list = await db.getExpenses(_selectedMonth.month, _selectedMonth.year);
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
    await db.deleteExpense(id);
    _loadEntries();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Expense entry deleted.')),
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
      // Load user profile details
      final settings = await SettingsService.loadSettings();
      
      // Generate Excel
      final excelPath = await ExcelExportService.exportExpenses(
        entries: _entries,
        month: _selectedMonth.month,
        year: _selectedMonth.year,
        empName: settings.empName,
        empCode: settings.empCode,
        division: settings.division,
        region: settings.region,
        salesAmount: settings.salesAmount,
      );

      // Collect all local attachment paths
      final allAttachmentPaths = <String>[];
      for (final entry in _entries) {
        if (entry.attachments != null && entry.attachments!.trim().isNotEmpty) {
          final paths = entry.attachments!.split(',').where((p) => p.trim().isNotEmpty);
          allAttachmentPaths.addAll(paths);
        }
      }

      setState(() => _isLoading = false);

      if (!mounted) return;

      if (allAttachmentPaths.isEmpty) {
        // Share plain Excel sheet
        await Share.shareXFiles([XFile(excelPath)], text: 'Expenses Report for ${DateFormat('MMMM yyyy').format(_selectedMonth)}');
      } else {
        // Prompt user for Zip bundle or plain Excel
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Export Options'),
            content: Text(
              'This month has ${allAttachmentPaths.length} attachment files. Do you want to bundle them into a ZIP archive along with the Excel spreadsheet?'
            ),
            actions: [
              TextButton(
                onPressed: () async {
                  Navigator.pop(context);
                  await Share.shareXFiles([XFile(excelPath)], text: 'Excel Spreadsheet Only');
                },
                child: const Text('Excel Only'),
              ),
              ElevatedButton(
                onPressed: () async {
                  Navigator.pop(context);
                  setState(() => _isLoading = true);
                  final zipPath = await ZipService.createExpensesZip(
                    excelPath: excelPath,
                    attachmentPaths: allAttachmentPaths,
                    month: _selectedMonth.month,
                    year: _selectedMonth.year,
                  );
                  setState(() => _isLoading = false);
                  await Share.shareXFiles([XFile(zipPath)], text: 'Report ZIP Bundle');
                },
                child: const Text('Export ZIP Bundle'),
              ),
            ],
          ),
        );
      }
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
            const Text('Expenses Report'),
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
                      Icon(Icons.receipt_long, size: 64, color: Colors.grey.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text(
                        'No expenses logged for $monthStr.',
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text('Add First Entry'),
                        onPressed: () async {
                          await Navigator.pushNamed(context, '/expenses/form', arguments: {'month': _selectedMonth});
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
                    final dateStr = DateFormat('dd MMM').format(entry.date);
                    final attachmentCount = entry.attachments?.split(',').where((p) => p.trim().isNotEmpty).length ?? 0;
                    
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
                            content: const Text('Are you sure you want to delete this expense log?'),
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
                            entry.customerName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${entry.fromPlace} → ${entry.toPlace} (${entry.modeOfTravel})'),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(Icons.location_on_outlined, size: 12, color: theme.colorScheme.secondary),
                                  const SizedBox(width: 4),
                                  Text('${entry.finalDistanceKm} km'),
                                  if (attachmentCount > 0) ...[
                                    const SizedBox(width: 12),
                                    Icon(Icons.attach_file, size: 12, color: theme.colorScheme.primary),
                                    const SizedBox(width: 2),
                                    Text('$attachmentCount attachments'),
                                  ],
                                ],
                              ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '₹${entry.amount.toStringAsFixed(2)}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.green),
                              ),
                              const SizedBox(width: 8),
                              IconButton(
                                icon: const Icon(Icons.edit, size: 20),
                                onPressed: () async {
                                  await Navigator.pushNamed(context, '/expenses/form', arguments: {'entry': entry});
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
              heroTag: 'export_expenses',
              backgroundColor: theme.colorScheme.secondary,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.share),
              label: const Text('Export Excel'),
              onPressed: _exportReport,
            ),
            const SizedBox(height: 12),
          ],
          FloatingActionButton(
            heroTag: 'add_expense',
            child: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.pushNamed(context, '/expenses/form', arguments: {'month': _selectedMonth});
              _loadEntries();
            },
          ),
        ],
      ),
    );
  }
}
