import 'dart:io';
import 'package:archive/archive_io.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class ZipService {
  /// Bundles the Excel report and all selected attachment files into a ZIP archive.
  /// Returns the path to the generated ZIP file.
  static Future<String> createExpensesZip({
    required String excelPath,
    required List<String> attachmentPaths,
    required int month,
    required int year,
  }) async {
    final monthName = DateFormat('MMMM').format(DateTime(year, month));
    final tempDir = await getTemporaryDirectory();
    
    final zipFilename = 'Expenses_Report_${monthName}_$year.zip';
    final zipPath = p.join(tempDir.path, zipFilename);
    
    // Use ZipFileEncoder from archive package
    final encoder = ZipFileEncoder();
    encoder.create(zipPath);
    
    // 1. Add Excel file at the root of the ZIP
    final excelFile = File(excelPath);
    if (await excelFile.exists()) {
      encoder.addFile(excelFile, p.basename(excelPath));
    }
    
    // 2. Add each attachment file under the 'attachments/' subfolder in the ZIP
    for (final path in attachmentPaths) {
      final file = File(path);
      if (await file.exists()) {
        final destPathInZip = 'attachments/${p.basename(path)}';
        encoder.addFile(file, destPathInZip);
      }
    }
    
    encoder.close();
    return zipPath;
  }
}
