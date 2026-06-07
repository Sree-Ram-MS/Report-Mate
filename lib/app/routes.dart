import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/expenses/expense_list_screen.dart';
import '../screens/expenses/expense_form_screen.dart';
import '../screens/complaints/complaint_list_screen.dart';
import '../screens/complaints/complaint_form_screen.dart';
import '../screens/rejected_spares/spares_list_screen.dart';
import '../screens/rejected_spares/spares_form_screen.dart';
import '../services/database_service.dart';

class AppRoutes {
  static const String home = '/';
  static const String settings = '/settings';
  static const String expenses = '/expenses';
  static const String expensesForm = '/expenses/form';
  static const String complaints = '/complaints';
  static const String complaintsForm = '/complaints/form';
  static const String spares = '/spares';
  static const String sparesForm = '/spares/form';

  static Route<dynamic>? onGenerateRoute(RouteSettings settingsRoute) {
    switch (settingsRoute.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case expenses:
        final month = settingsRoute.arguments as DateTime? ?? DateTime.now();
        return MaterialPageRoute(builder: (_) => ExpenseListScreen(initialMonth: month));
      case expensesForm:
        final args = settingsRoute.arguments as Map<String, dynamic>?;
        final entry = args?['entry'] as ExpenseEntry?;
        final month = args?['month'] as DateTime?;
        return MaterialPageRoute(
          builder: (_) => ExpenseFormScreen(editingEntry: entry, initialMonth: month),
        );
      case complaints:
        final month = settingsRoute.arguments as DateTime? ?? DateTime.now();
        return MaterialPageRoute(builder: (_) => ComplaintListScreen(initialMonth: month));
      case complaintsForm:
        final args = settingsRoute.arguments as Map<String, dynamic>?;
        final entry = args?['entry'] as ComplaintEntry?;
        final month = args?['month'] as DateTime?;
        return MaterialPageRoute(
          builder: (_) => ComplaintFormScreen(editingEntry: entry, initialMonth: month),
        );
      case spares:
        final month = settingsRoute.arguments as DateTime? ?? DateTime.now();
        return MaterialPageRoute(builder: (_) => SparesListScreen(initialMonth: month));
      case sparesForm:
        final args = settingsRoute.arguments as Map<String, dynamic>?;
        final entry = args?['entry'] as RejectedSpareEntry?;
        final month = args?['month'] as DateTime?;
        return MaterialPageRoute(
          builder: (_) => SparesFormScreen(editingEntry: entry, initialMonth: month),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settingsRoute.name}')),
          ),
        );
    }
  }
}
