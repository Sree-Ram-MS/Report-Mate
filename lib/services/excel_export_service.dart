import 'dart:io';
import 'package:excel/excel.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;
import 'database_service.dart';

class ExcelExportService {
  static final _dateFormat = DateFormat('dd-MM-yyyy');

  /// Helper to style cells
  static void _styleCell(
    Sheet sheet,
    CellIndex index, {
    String? bgHex,
    String? fontHex,
    bool bold = false,
    bool border = true,
    HorizontalAlign align = HorizontalAlign.Left,
    double size = 11,
  }) {
    final cell = sheet.cell(index);
    final borderSide = Border(borderStyle: BorderStyle.Thin, borderColorHex: ExcelColor.fromHexString('#CCCCCC'));
    cell.cellStyle = CellStyle(
      backgroundColorHex: bgHex != null ? ExcelColor.fromHexString(bgHex) : ExcelColor.none,
      fontColorHex: fontHex != null ? ExcelColor.fromHexString(fontHex) : ExcelColor.none,
      bold: bold,
      fontFamily: getFontFamily(FontFamily.Calibri),
      horizontalAlign: align,
      verticalAlign: VerticalAlign.Center,
      underline: Underline.None,
      fontSize: size.toInt(),
      leftBorder: border ? borderSide : null,
      rightBorder: border ? borderSide : null,
      topBorder: border ? borderSide : null,
      bottomBorder: border ? borderSide : null,
    );
  }

  /// Generates the Expenses Report and returns the file path
  static Future<String> exportExpenses({
    required List<ExpenseEntry> entries,
    required int month,
    required int year,
    required String empName,
    required String empCode,
    required String division,
    required String region,
    required double salesAmount,
  }) async {
    final excel = Excel.createExcel();
    final defaultSheetName = excel.sheets.keys.first;
    final sheet = excel['Expenses'];
    if (defaultSheetName != 'Expenses') {
      excel.delete(defaultSheetName);
    }
    
    final monthName = DateFormat('MMMM').format(DateTime(year, month));
    final monthYearStr = '$monthName $year';

    // 1. Title Row: Merged
    sheet.merge(
      CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0),
      CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: 0),
      customValue: TextCellValue('Expenses Report'),
    );
    _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0),
        bgHex: '#92D050', fontHex: '#FFFFFF', bold: true, size: 16, align: HorizontalAlign.Center);
    
    // Set heights
    sheet.setRowHeight(0, 40);

    // 2. Metadata Rows
    // Row 2: Name, Emp Code, Month, Sales Amount
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 1)).value = TextCellValue('Technician Name:');
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: 1)).value = TextCellValue(empName);
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: 1)).value = TextCellValue('Emp Code:');
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: 1)).value = TextCellValue(empCode);
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: 1)).value = TextCellValue('Month:');
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: 1)).value = TextCellValue(monthYearStr);
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: 1)).value = TextCellValue('Sales Amount:');
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: 1)).value = DoubleCellValue(salesAmount);

    // Row 3: Division, Region
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 2)).value = TextCellValue('Division:');
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: 2)).value = TextCellValue(division);
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: 2)).value = TextCellValue('Region:');
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: 2)).value = TextCellValue(region);

    // Style metadata labels
    for (int r = 1; r <= 2; r++) {
      sheet.setRowHeight(r, 22);
      for (int c = 0; c < 17; c++) {
        final val = sheet.cell(CellIndex.indexByColumnRow(columnIndex: c, rowIndex: r)).value;
        if (val != null && val.toString().endsWith(':')) {
          _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: c, rowIndex: r), bold: true, border: false);
        } else {
          _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: c, rowIndex: r), border: false);
        }
      }
    }

    // 3. Headers Row (Row 4, index 3)
    final headers = [
      'Date', 'Worked Place', 'From', 'To', 'Customer Name', 'Dealer/Dist. Name',
      'Mode of Travel', 'Final Distance km', 'Train/Bus', 'Auto/Cab',
      'Hotel Bill', 'Food Expense', 'Misc. Expenses', 'Compt.', 'Machine Sl.No.',
      'Amount', 'Remarks'
    ];
    sheet.setRowHeight(3, 28);
    for (int i = 0; i < headers.length; i++) {
      final idx = CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 3);
      sheet.cell(idx).value = TextCellValue(headers[i]);
      _styleCell(sheet, idx, bgHex: '#EAEAEA', fontHex: '#000000', bold: true, align: HorizontalAlign.Center);
    }

    // 4. Data Rows
    int startRow = 4;
    for (int i = 0; i < entries.length; i++) {
      final entry = entries[i];
      final rowIdx = startRow + i;
      sheet.setRowHeight(rowIdx, 20);
      final isEven = i % 2 == 0;
      final rowBg = isEven ? '#FFFFFF' : '#F9F9F9';

      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIdx)).value = TextCellValue(_dateFormat.format(entry.date));
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIdx)).value = TextCellValue(entry.workedPlace);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIdx)).value = TextCellValue(entry.fromPlace);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIdx)).value = TextCellValue(entry.toPlace);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: rowIdx)).value = TextCellValue(entry.customerName);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: rowIdx)).value = TextCellValue(entry.dealerDistName);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: rowIdx)).value = TextCellValue(entry.modeOfTravel);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: rowIdx)).value = DoubleCellValue(entry.finalDistanceKm);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: rowIdx)).value = DoubleCellValue(entry.trainBus ?? 0.0);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: rowIdx)).value = DoubleCellValue(entry.autoCab ?? 0.0);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: rowIdx)).value = DoubleCellValue(entry.hotelBill ?? 0.0);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: rowIdx)).value = DoubleCellValue(entry.foodExpense ?? 0.0);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: rowIdx)).value = DoubleCellValue(entry.miscExpenses ?? 0.0);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: rowIdx)).value = TextCellValue(entry.compt ?? '');
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: rowIdx)).value = TextCellValue(entry.machineSlNo ?? '');
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: rowIdx)).value = DoubleCellValue(entry.amount);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: rowIdx)).value = TextCellValue(entry.remarks ?? '');

      // Style row cells
      for (int c = 0; c < headers.length; c++) {
        final align = (c >= 7 && c <= 12) || c == 15 ? HorizontalAlign.Right : HorizontalAlign.Left;
        _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: c, rowIndex: rowIdx), bgHex: rowBg, align: align);
      }
    }

    // 5. Totals Row
    final totalRowIdx = startRow + entries.length;
    sheet.setRowHeight(totalRowIdx, 25);
    sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: totalRowIdx)).value = TextCellValue('Total');
    _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: totalRowIdx), bgHex: '#EAEAEA', bold: true);
    
    // Fill other non-sum columns with styling
    for (int c = 1; c < 7; c++) {
      _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: c, rowIndex: totalRowIdx), bgHex: '#EAEAEA');
    }
    _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: totalRowIdx), bgHex: '#EAEAEA');
    _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: totalRowIdx), bgHex: '#EAEAEA');
    _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: totalRowIdx), bgHex: '#EAEAEA');

    // SUM formulas/values
    final sumCols = [7, 8, 9, 10, 11, 12, 15];
    final letters = ['A','B','C','D','E','F','G','H','I','J','K','L','M','N','O','P','Q'];
    for (final col in sumCols) {
      final colLetter = letters[col];
      final startExcelRow = startRow + 1; // 1-based index in Excel formula
      final endExcelRow = totalRowIdx; // 1-based index in Excel formula
      
      final formula = 'SUM($colLetter$startExcelRow:$colLetter$endExcelRow)';
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: col, rowIndex: totalRowIdx)).value = FormulaCellValue(formula);
      _styleCell(
        sheet,
        CellIndex.indexByColumnRow(columnIndex: col, rowIndex: totalRowIdx),
        bgHex: '#EAEAEA',
        bold: true,
        align: HorizontalAlign.Right,
      );
    }

    // Save File
    final dir = await getTemporaryDirectory();
    final filename = 'Expenses_Report_${empName.replaceAll(' ', '_')}_${monthName}_$year.xlsx';
    final fullPath = p.join(dir.path, filename);
    
    final bytes = excel.save();
    if (bytes != null) {
      await File(fullPath).writeAsBytes(bytes);
    }
    return fullPath;
  }

  /// Generates the Complaint Database Report and returns the file path
  static Future<String> exportComplaints({
    required List<ComplaintEntry> entries,
    required int month,
    required int year,
  }) async {
    final excel = Excel.createExcel();
    final defaultSheetName = excel.sheets.keys.first;
    final sheet = excel['Complaints'];
    if (defaultSheetName != 'Complaints') {
      excel.delete(defaultSheetName);
    }

    final monthName = DateFormat('MMMM').format(DateTime(year, month));

    // Define categories
    final categories = ['POC', 'MINI', 'CURE/INTELI', 'CPAP/BIPAP', 'OTHERS'];

    // Group entries by category
    final Map<String, List<ComplaintEntry>> categorizedEntries = {
      'POC': [],
      'MINI': [],
      'CURE/INTELI': [],
      'CPAP/BIPAP': [],
      'OTHERS': [],
    };

    for (final entry in entries) {
      final code = entry.productCode.toUpperCase();
      if (code.contains('POC')) {
        categorizedEntries['POC']!.add(entry);
      } else if (code.contains('MINI')) {
        categorizedEntries['MINI']!.add(entry);
      } else if (code.contains('CURE') || code.contains('INTELI')) {
        categorizedEntries['CURE/INTELI']!.add(entry);
      } else if (code.contains('CPAP') || code.contains('BIPAP')) {
        categorizedEntries['CPAP/BIPAP']!.add(entry);
      } else {
        categorizedEntries['OTHERS']!.add(entry);
      }
    }

    final headers = [
      'Sl.No', 'Complaint Received Date', 'Complaint No', 'Attended By',
      'Product Code', 'Chinese SLNo', 'Warranty Details', 'Repeated Complaint',
      'No Of Times', 'Dealer Name', 'State', 'Location', 'Problem Observed',
      'Parts Replaced', 'Remarks', 'Service Cost Spent', 'Service Charge Received',
      'Inv Date', 'Receipt No/Inv No', 'Total Machine Run Hours', 'Complaint Solved Date',
      'Complaint Received Time', 'Complaint Solved Time', 'Customer Mobile'
    ];

    int currentRow = 0;

    for (int k = 0; k < categories.length; k++) {
      final category = categories[k];
      final categoryEntries = categorizedEntries[category]!;

      // 1. Title Row: Merged
      sheet.merge(
        CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: currentRow),
        CellIndex.indexByColumnRow(columnIndex: 23, rowIndex: currentRow),
        customValue: TextCellValue('$monthName - $year Monthly Service Complaints ( $category )'),
      );
      _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: currentRow),
          bgHex: '#4F81BD', fontHex: '#FFFFFF', bold: true, size: 14, align: HorizontalAlign.Center);
      sheet.setRowHeight(currentRow, 35);
      currentRow++;

      // 2. Headers Row
      sheet.setRowHeight(currentRow, 28);
      for (int i = 0; i < headers.length; i++) {
        final idx = CellIndex.indexByColumnRow(columnIndex: i, rowIndex: currentRow);
        sheet.cell(idx).value = TextCellValue(headers[i]);
        _styleCell(sheet, idx, bgHex: '#DCE6F1', fontHex: '#000000', bold: true, align: HorizontalAlign.Center);
      }
      currentRow++;

      // 3. Data / Empty Row
      if (categoryEntries.isEmpty) {
        // Output exactly one empty row with styled empty cells
        sheet.setRowHeight(currentRow, 20);
        for (int c = 0; c < headers.length; c++) {
          final idx = CellIndex.indexByColumnRow(columnIndex: c, rowIndex: currentRow);
          sheet.cell(idx).value = TextCellValue('');
          final align = c == 0 || c == 8 || c == 15 || c == 16 || c == 19 ? HorizontalAlign.Right : HorizontalAlign.Left;
          _styleCell(sheet, idx, bgHex: '#FFFFFF', align: align);
        }
        currentRow++;
      } else {
        // Output entries
        for (int i = 0; i < categoryEntries.length; i++) {
          final entry = categoryEntries[i];
          sheet.setRowHeight(currentRow, 20);
          final isEven = i % 2 == 0;
          final rowBg = isEven ? '#FFFFFF' : '#F2F5F8';

          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: currentRow)).value = IntCellValue(i + 1); // Auto Sl. No
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: currentRow)).value = TextCellValue(_dateFormat.format(entry.complaintReceivedDate));
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: currentRow)).value = TextCellValue(entry.complaintNo);
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: currentRow)).value = TextCellValue(entry.attendedBy);
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 4, rowIndex: currentRow)).value = TextCellValue(entry.productCode);
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 5, rowIndex: currentRow)).value = TextCellValue(entry.chineseSLNo ?? '');
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 6, rowIndex: currentRow)).value = TextCellValue(entry.warrantyDetails ?? '');
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 7, rowIndex: currentRow)).value = TextCellValue(entry.repeatedComplaint ? 'Yes' : 'No');
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 8, rowIndex: currentRow)).value = IntCellValue(entry.noOfTimes ?? 0);
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 9, rowIndex: currentRow)).value = TextCellValue(entry.dealerName);
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 10, rowIndex: currentRow)).value = TextCellValue(entry.state);
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 11, rowIndex: currentRow)).value = TextCellValue(entry.location);
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 12, rowIndex: currentRow)).value = TextCellValue(entry.problemObserved);
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 13, rowIndex: currentRow)).value = TextCellValue(entry.partsReplaced ?? '');
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 14, rowIndex: currentRow)).value = TextCellValue(entry.remarks ?? '');
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 15, rowIndex: currentRow)).value = DoubleCellValue(entry.serviceCostSpent ?? 0.0);
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 16, rowIndex: currentRow)).value = DoubleCellValue(entry.serviceChargeReceived ?? 0.0);
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 17, rowIndex: currentRow)).value = TextCellValue(entry.invDate != null ? _dateFormat.format(entry.invDate!) : '');
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 18, rowIndex: currentRow)).value = TextCellValue(entry.receiptNoInvNo ?? '');
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 19, rowIndex: currentRow)).value = DoubleCellValue(entry.totalMachineRunHours ?? 0.0);
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 20, rowIndex: currentRow)).value = TextCellValue(entry.complaintSolvedDate != null ? _dateFormat.format(entry.complaintSolvedDate!) : '');
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 21, rowIndex: currentRow)).value = TextCellValue(entry.complaintReceivedTime ?? '');
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 22, rowIndex: currentRow)).value = TextCellValue(entry.complaintSolvedTime ?? '');
          sheet.cell(CellIndex.indexByColumnRow(columnIndex: 23, rowIndex: currentRow)).value = TextCellValue(entry.customerMobile ?? '');

          // Style row cells
          for (int c = 0; c < headers.length; c++) {
            final align = c == 0 || c == 8 || c == 15 || c == 16 || c == 19 ? HorizontalAlign.Right : HorizontalAlign.Left;
            _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: c, rowIndex: currentRow), bgHex: rowBg, align: align);
          }
          currentRow++;
        }
      }

      // 4. Separator Row between sections (except the last section)
      if (k < categories.length - 1) {
        sheet.setRowHeight(currentRow, 15);
        currentRow++;
      }
    }

    // Save File
    final dir = await getTemporaryDirectory();
    final filename = 'Complaint_Database_${monthName}_$year.xlsx';
    final fullPath = p.join(dir.path, filename);

    final bytes = excel.save();
    if (bytes != null) {
      await File(fullPath).writeAsBytes(bytes);
    }
    return fullPath;
  }

  /// Generates the Rejected Spare Report and returns the file path
  static Future<String> exportRejectedSpares({
    required List<RejectedSpareEntry> entries,
    required int month,
    required int year,
  }) async {
    final excel = Excel.createExcel();
    final defaultSheetName = excel.sheets.keys.first;
    final sheet = excel['Rejected Spares'];
    if (defaultSheetName != 'Rejected Spares') {
      excel.delete(defaultSheetName);
    }

    final monthName = DateFormat('MMMM').format(DateTime(year, month));

    // 1. Title Row: Merged
    sheet.merge(
      CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0),
      CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: 0),
      customValue: TextCellValue('Rejected Spare Report — $monthName $year'),
    );
    _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: 0),
        bgHex: '#C0504D', fontHex: '#FFFFFF', bold: true, size: 14, align: HorizontalAlign.Center);
    sheet.setRowHeight(0, 35);

    // 2. Headers Row (Row 2, index 1)
    final headers = ['Sl. No', 'Item Name', 'Description of faulty', 'Quantity'];
    sheet.setRowHeight(1, 28);
    for (int i = 0; i < headers.length; i++) {
      final idx = CellIndex.indexByColumnRow(columnIndex: i, rowIndex: 1);
      sheet.cell(idx).value = TextCellValue(headers[i]);
      _styleCell(sheet, idx, bgHex: '#F2DCDB', fontHex: '#000000', bold: true, align: HorizontalAlign.Center);
    }

    // 3. Data Rows
    int startRow = 2;
    for (int i = 0; i < entries.length; i++) {
      final entry = entries[i];
      final rowIdx = startRow + i;
      sheet.setRowHeight(rowIdx, 20);
      final isEven = i % 2 == 0;
      final rowBg = isEven ? '#FFFFFF' : '#FAF2F2';

      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 0, rowIndex: rowIdx)).value = IntCellValue(i + 1); // Auto Sl. No
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 1, rowIndex: rowIdx)).value = TextCellValue(entry.itemName);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 2, rowIndex: rowIdx)).value = TextCellValue(entry.descriptionOfFaulty);
      sheet.cell(CellIndex.indexByColumnRow(columnIndex: 3, rowIndex: rowIdx)).value = IntCellValue(entry.quantity);

      // Style row cells
      for (int c = 0; c < headers.length; c++) {
        final align = c == 0 || c == 3 ? HorizontalAlign.Right : HorizontalAlign.Left;
        _styleCell(sheet, CellIndex.indexByColumnRow(columnIndex: c, rowIndex: rowIdx), bgHex: rowBg, align: align);
      }
    }

    // Save File
    final dir = await getTemporaryDirectory();
    final filename = 'Rejected_Spare_Report_${monthName}_$year.xlsx';
    final fullPath = p.join(dir.path, filename);
    
    final bytes = excel.save();
    if (bytes != null) {
      await File(fullPath).writeAsBytes(bytes);
    }
    return fullPath;
  }
}
