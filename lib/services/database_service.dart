import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

part 'database_service.g.dart';

class ExpenseEntries extends Table {
  TextColumn get id => text()();
  DateTimeColumn get date => dateTime()();
  TextColumn get workedPlace => text()();
  TextColumn get fromPlace => text().named('from_place')();
  TextColumn get toPlace => text().named('to_place')();
  TextColumn get customerName => text()();
  TextColumn get dealerDistName => text()();
  TextColumn get modeOfTravel => text()();
  RealColumn get finalDistanceKm => real()();
  RealColumn get trainBus => real().nullable()();
  RealColumn get autoCab => real().nullable()();
  RealColumn get hotelBill => real().nullable()();
  RealColumn get foodExpense => real().nullable()();
  RealColumn get miscExpenses => real().nullable()();
  TextColumn get compt => text().nullable()();
  TextColumn get machineSlNo => text().nullable()();
  RealColumn get amount => real()();
  TextColumn get remarks => text().nullable()();
  IntColumn get month => integer()();
  IntColumn get year => integer()();
  TextColumn get attachments => text().nullable()(); // Comma-separated file paths

  @override
  Set<Column> get primaryKey => {id};
}

class ComplaintEntries extends Table {
  TextColumn get id => text()();
  IntColumn get slNo => integer().autoIncrement()();
  DateTimeColumn get complaintReceivedDate => dateTime()();
  TextColumn get complaintNo => text()();
  TextColumn get attendedBy => text()();
  TextColumn get productCode => text()();
  TextColumn get chineseSLNo => text().nullable()();
  TextColumn get warrantyDetails => text().nullable()();
  BoolColumn get repeatedComplaint => boolean()();
  IntColumn get noOfTimes => integer().nullable()();
  TextColumn get dealerName => text()();
  TextColumn get state => text()();
  TextColumn get location => text()();
  TextColumn get problemObserved => text()();
  TextColumn get partsReplaced => text().nullable()();
  TextColumn get remarks => text().nullable()();
  RealColumn get serviceCostSpent => real().nullable()();
  RealColumn get serviceChargeReceived => real().nullable()();
  DateTimeColumn get invDate => dateTime().nullable()();
  TextColumn get receiptNoInvNo => text().nullable()();
  RealColumn get totalMachineRunHours => real().nullable()();
  DateTimeColumn get complaintSolvedDate => dateTime().nullable()();
  TextColumn get complaintReceivedTime => text().nullable()();
  TextColumn get complaintSolvedTime => text().nullable()();
  TextColumn get customerMobile => text().nullable()();
  IntColumn get month => integer()();
  IntColumn get year => integer()();
}

class RejectedSpareEntries extends Table {
  TextColumn get id => text()();
  IntColumn get slNo => integer().autoIncrement()();
  TextColumn get itemName => text()();
  TextColumn get descriptionOfFaulty => text()();
  IntColumn get quantity => integer()();
  IntColumn get month => integer()();
  IntColumn get year => integer()();
}

@DriftDatabase(tables: [ExpenseEntries, ComplaintEntries, RejectedSpareEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // ----------------- Expense CRUD -----------------
  Future<List<ExpenseEntry>> getExpenses(int month, int year) {
    return (select(expenseEntries)
          ..where((t) => t.month.equals(month) & t.year.equals(year))
          ..orderBy([(t) => OrderingTerm(expression: t.date, mode: OrderingMode.asc)]))
        .get();
  }

  Future<int> insertExpense(ExpenseEntriesCompanion entry) => into(expenseEntries).insert(entry);
  Future<bool> updateExpense(ExpenseEntry entry) => update(expenseEntries).replace(entry);
  Future<int> deleteExpense(String id) => (delete(expenseEntries)..where((t) => t.id.equals(id))).go();

  // ----------------- Complaint CRUD -----------------
  Future<List<ComplaintEntry>> getComplaints(int month, int year) {
    return (select(complaintEntries)
          ..where((t) => t.month.equals(month) & t.year.equals(year))
          ..orderBy([(t) => OrderingTerm(expression: t.complaintReceivedDate, mode: OrderingMode.asc)]))
        .get();
  }

  Future<int> insertComplaint(ComplaintEntriesCompanion entry) => into(complaintEntries).insert(entry);
  Future<bool> updateComplaint(ComplaintEntry entry) => update(complaintEntries).replace(entry);
  Future<int> deleteComplaint(String id) => (delete(complaintEntries)..where((t) => t.id.equals(id))).go();

  // ----------------- Rejected Spare CRUD -----------------
  Future<List<RejectedSpareEntry>> getRejectedSpares(int month, int year) {
    return (select(rejectedSpareEntries)
          ..where((t) => t.month.equals(month) & t.year.equals(year))
          ..orderBy([(t) => OrderingTerm(expression: t.slNo, mode: OrderingMode.asc)]))
        .get();
  }

  Future<int> insertRejectedSpare(RejectedSpareEntriesCompanion entry) => into(rejectedSpareEntries).insert(entry);
  Future<bool> updateRejectedSpare(RejectedSpareEntry entry) => update(rejectedSpareEntries).replace(entry);
  Future<int> deleteRejectedSpare(String id) => (delete(rejectedSpareEntries)..where((t) => t.id.equals(id))).go();

  // ----------------- Stats Queries -----------------
  Future<Map<String, int>> getMonthlyStats(int month, int year) async {
    final expenses = await (select(expenseEntries)..where((t) => t.month.equals(month) & t.year.equals(year))).get();
    final complaints = await (select(complaintEntries)..where((t) => t.month.equals(month) & t.year.equals(year))).get();
    final spares = await (select(rejectedSpareEntries)..where((t) => t.month.equals(month) & t.year.equals(year))).get();
    
    return {
      'expenses': expenses.length,
      'complaints': complaints.length,
      'spares': spares.length,
    };
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'reportmate.db'));
    return NativeDatabase(file);
  });
}

final db = AppDatabase();
