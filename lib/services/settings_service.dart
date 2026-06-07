import 'package:shared_preferences/shared_preferences.dart';

class UserSettings {
  final String empName;
  final String empCode;
  final String division;
  final String region;
  final double salesAmount;
  final String themeMode; // 'system', 'light', 'dark'
  final bool autoEmailEnabled;
  final int emailSendDay;

  UserSettings({
    required this.empName,
    required this.empCode,
    required this.division,
    required this.region,
    required this.salesAmount,
    required this.themeMode,
    required this.autoEmailEnabled,
    required this.emailSendDay,
  });
}

class SettingsService {
  static const _keyEmpName = 'settings_emp_name';
  static const _keyEmpCode = 'settings_emp_code';
  static const _keyDivision = 'settings_division';
  static const _keyRegion = 'settings_region';
  static const _keySalesAmount = 'settings_sales_amount';
  static const _keyThemeMode = 'settings_theme_mode';
  static const _keyAutoEmail = 'settings_auto_email';
  static const _keySendDay = 'settings_send_day';

  /// Save all settings
  static Future<void> saveSettings(UserSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyEmpName, settings.empName);
    await prefs.setString(_keyEmpCode, settings.empCode);
    await prefs.setString(_keyDivision, settings.division);
    await prefs.setString(_keyRegion, settings.region);
    await prefs.setDouble(_keySalesAmount, settings.salesAmount);
    await prefs.setString(_keyThemeMode, settings.themeMode);
    await prefs.setBool(_keyAutoEmail, settings.autoEmailEnabled);
    await prefs.setInt(_keySendDay, settings.emailSendDay);
  }

  /// Load settings (with default fallbacks)
  static Future<UserSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    return UserSettings(
      empName: prefs.getString(_keyEmpName) ?? '',
      empCode: prefs.getString(_keyEmpCode) ?? 'MEDHS/EMP',
      division: prefs.getString(_keyDivision) ?? 'Service Technician',
      region: prefs.getString(_keyRegion) ?? '',
      salesAmount: prefs.getDouble(_keySalesAmount) ?? 0.0,
      themeMode: prefs.getString(_keyThemeMode) ?? 'system',
      autoEmailEnabled: prefs.getBool(_keyAutoEmail) ?? false,
      emailSendDay: prefs.getInt(_keySendDay) ?? 1,
    );
  }
}
