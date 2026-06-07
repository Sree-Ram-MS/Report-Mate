import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../../services/database_service.dart';
import '../../services/excel_export_service.dart';
import '../../widgets/month_picker.dart';

class SparesListScreen extends StatefulWidget {
  final DateTime initialMonth;

  const SparesListScreen({Key? key, required this.initialMonth}) : super(key: key);

  @override
  State<SparesListScreen> createState() => _SparesListScreenState();
}

class _SparesListScreenState extends State<SparesListScreen> {
  late DateTime _selectedMonth;
  List<RejectedSpareEntry> _entries = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _selectedMonth = widget.initialMonth;
    _loadEntries();
  }

  Future<void> _loadEntries() async {
    setState(() => _isLoading = true);
    final list = await db.getRejectedSpares(_selectedMonth.month, _selectedMonth.year);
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
    await db.deleteRejectedSpare(id);
    _loadEntries();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Spare entry deleted.')),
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
      final excelPath = await ExcelExportService.exportRejectedSpares(
        entries: _entries,
        month: _selectedMonth.month,
        year: _selectedMonth.year,
      );

      setState(() => _isLoading = false);

      if (!mounted) return;
      await Share.shareXFiles([XFile(excelPath)], text: 'Rejected Spare Report for ${DateFormat('MMMM yyyy').format(_selectedMonth)}');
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
            const Text('Rejected Spare Report'),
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
                      Icon(Icons.build_circle, size: 64, color: Colors.grey.withOpacity(0.5)),
                      const SizedBox(height: 16),
                      Text(
                        'No rejected spares logged for $monthStr.',
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.add),
                        label: const Text('Add Spare Entry'),
                        onPressed: () async {
                          await Navigator.pushNamed(context, '/spares/form', arguments: {'month': _selectedMonth});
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
                            content: const Text('Are you sure you want to delete this spares record?'),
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
                            child: Text('${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
                          ),
                          title: Text(
                            entry.itemName,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            entry.descriptionOfFaulty,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Qty: ${entry.quantity}',
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                              ),
                              const SizedBox(width: 12),
                              IconButton(
                                icon: const Icon(Icons.edit, size: 20),
                                onPressed: () async {
                                  await Navigator.pushNamed(context, '/spares/form', arguments: {'entry': entry});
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
              heroTag: 'export_spares',
              backgroundColor: theme.colorScheme.secondary,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.share),
              label: const Text('Export Excel'),
              onPressed: _exportReport,
            ),
            const SizedBox(height: 12),
          ],
          FloatingActionButton(
            heroTag: 'add_spare',
            child: const Icon(Icons.add),
            onPressed: () async {
              await Navigator.pushNamed(context, '/spares/form', arguments: {'month': _selectedMonth});
              _loadEntries();
            },
          ),
        ],
      ),
    );
  }
}
