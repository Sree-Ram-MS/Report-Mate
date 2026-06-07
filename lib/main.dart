import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:workmanager/workmanager.dart';
import 'app/theme.dart';
import 'app/routes.dart';
import 'services/database_service.dart';
import 'services/settings_service.dart';
import 'services/excel_export_service.dart';
import 'services/zip_service.dart';
import 'services/email_service.dart';

const String autoEmailTask = "com.reportmate.autoEmailTask";

@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    try {
      final settings = await SettingsService.loadSettings();
      if (!settings.autoEmailEnabled) return true;

      final now = DateTime.now();
      // Check if today matches sendDay
      if (now.day != settings.emailSendDay) {
        return true; // Not the configured day yet
      }

      // If it is the sendDay, gather reports for the PREVIOUS month
      // Go back a few days to get the previous month
      final targetMonthDate = now.subtract(const Duration(days: 5));
      final month = targetMonthDate.month;
      final year = targetMonthDate.year;
      final monthName = DateFormat('MMMM').format(targetMonthDate);

      // Load database records
      final expenses = await db.getExpenses(month, year);
      final complaints = await db.getComplaints(month, year);
      final spares = await db.getRejectedSpares(month, year);

      // Export report spreadsheets
      final excelExpenses = await ExcelExportService.exportExpenses(
        entries: expenses,
        month: month,
        year: year,
        empName: settings.empName,
        empCode: settings.empCode,
        division: settings.division,
        region: settings.region,
        salesAmount: settings.salesAmount,
      );

      final excelComplaints = await ExcelExportService.exportComplaints(
        entries: complaints,
        month: month,
        year: year,
      );

      final excelSpares = await ExcelExportService.exportRejectedSpares(
        entries: spares,
        month: month,
        year: year,
      );

      // Collect all local attachment paths
      final allAttachmentPaths = <String>[];
      for (final entry in expenses) {
        if (entry.attachments != null && entry.attachments!.trim().isNotEmpty) {
          final paths = entry.attachments!.split(',').where((p) => p.trim().isNotEmpty);
          allAttachmentPaths.addAll(paths);
        }
      }

      String finalExpensesPath = excelExpenses;
      if (allAttachmentPaths.isNotEmpty) {
        // Zip spreadsheet and its attachments
        finalExpensesPath = await ZipService.createExpensesZip(
          excelPath: excelExpenses,
          attachmentPaths: allAttachmentPaths,
          month: month,
          year: year,
        );
      }

      final smtp = await EmailService.loadConfig();
      if (smtp != null) {
        await EmailService.sendEmail(
          config: smtp,
          empName: settings.empName,
          division: settings.division,
          monthName: monthName,
          year: year,
          filePaths: [finalExpensesPath, excelComplaints, excelSpares],
        );
      }
    } catch (e) {
      debugPrint('Background auto-send error: $e');
      return false; // Retry later
    }
    return true;
  });
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize background scheduler
  try {
    await Workmanager().initialize(
      callbackDispatcher,
      isInDebugMode: false,
    );
    
    // Register checker task if configured
    final settings = await SettingsService.loadSettings();
    if (settings.autoEmailEnabled) {
      await Workmanager().registerPeriodicTask(
        "daily_report_checker",
        autoEmailTask,
        frequency: const Duration(hours: 24),
      );
    } else {
      await Workmanager().cancelAll();
    }
  } catch (e) {
    debugPrint('Failed to initialize Workmanager: $e');
  }

  runApp(const ReportMateApp());
}

class ReportMateApp extends StatelessWidget {
  const ReportMateApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ReportMate',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Dynamically follows system theme
      initialRoute: AppRoutes.home,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      debugShowCheckedModeBanner: false,
    );
  }
}
