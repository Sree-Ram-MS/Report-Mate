import 'dart:io';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SmtpConfig {
  final String host;
  final int port;
  final bool secure;
  final String username;
  final String password;
  final String recipientEmail;

  SmtpConfig({
    required this.host,
    required this.port,
    required this.secure,
    required this.username,
    required this.password,
    required this.recipientEmail,
  });
}

class EmailService {
  static const _keyHost = 'smtp_host';
  static const _keyPort = 'smtp_port';
  static const _keySecure = 'smtp_secure';
  static const _keyUsername = 'smtp_username';
  static const _keyPassword = 'smtp_password';
  static const _keyRecipient = 'smtp_recipient';

  /// Save SMTP config to SharedPreferences
  static Future<void> saveConfig(SmtpConfig config) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyHost, config.host);
    await prefs.setInt(_keyPort, config.port);
    await prefs.setBool(_keySecure, config.secure);
    await prefs.setString(_keyUsername, config.username);
    await prefs.setString(_keyPassword, config.password);
    await prefs.setString(_keyRecipient, config.recipientEmail);
  }

  /// Load SMTP config from SharedPreferences
  static Future<SmtpConfig?> loadConfig() async {
    final prefs = await SharedPreferences.getInstance();
    final host = prefs.getString(_keyHost);
    final port = prefs.getInt(_keyPort);
    final secure = prefs.getBool(_keySecure);
    final username = prefs.getString(_keyUsername);
    final password = prefs.getString(_keyPassword);
    final recipient = prefs.getString(_keyRecipient);

    if (host == null || port == null || secure == null || username == null || password == null || recipient == null) {
      return null;
    }

    return SmtpConfig(
      host: host,
      port: port,
      secure: secure,
      username: username,
      password: password,
      recipientEmail: recipient,
    );
  }

  /// Sends the reports via SMTP
  static Future<void> sendEmail({
    required SmtpConfig config,
    required String empName,
    required String division,
    required String monthName,
    required int year,
    required List<String> filePaths,
  }) async {
    final smtpServer = SmtpServer(
      config.host,
      port: config.port,
      ssl: config.secure,
      username: config.username,
      password: config.password,
    );

    final attachmentsText = filePaths.map((p) => '  • ${p.split(Platform.pathSeparator).last}').join('\n');

    final message = Message()
      ..from = Address(config.username, empName)
      ..recipients.add(config.recipientEmail)
      ..subject = 'Monthly Reports — $monthName $year [$division]'
      ..text = '''Hi,

Please find attached the monthly reports for $monthName $year:
$attachmentsText

Generated automatically by ReportMate.

— $empName''';

    for (final filePath in filePaths) {
      final file = File(filePath);
      if (await file.exists()) {
        message.attachments.add(FileAttachment(file));
      }
    }

    try {
      await send(message, smtpServer);
    } catch (e) {
      throw Exception('Failed to send email: $e');
    }
  }
}
