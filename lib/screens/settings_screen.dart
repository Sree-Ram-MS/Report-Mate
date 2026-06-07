import 'dart:io';
import 'package:flutter/material.dart';
import '../../services/settings_service.dart';
import '../../services/email_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();

  // Profile controllers
  final _nameController = TextEditingController();
  final _codeController = TextEditingController();
  final _divisionController = TextEditingController();
  final _regionController = TextEditingController();
  final _salesAmountController = TextEditingController();

  // SMTP controllers
  final _hostController = TextEditingController();
  final _portController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _recipientController = TextEditingController();
  bool _secureSmtp = true;
  bool _autoEmail = false;
  int _sendDay = 1;

  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadAllSettings();
  }

  Future<void> _loadAllSettings() async {
    setState(() => _isLoading = true);
    final settings = await SettingsService.loadSettings();
    final smtp = await EmailService.loadConfig();

    _nameController.text = settings.empName;
    _codeController.text = settings.empCode;
    _divisionController.text = settings.division;
    _regionController.text = settings.region;
    _salesAmountController.text = settings.salesAmount.toString();
    _autoEmail = settings.autoEmailEnabled;
    _sendDay = settings.emailSendDay;

    if (smtp != null) {
      _hostController.text = smtp.host;
      _portController.text = smtp.port.toString();
      _secureSmtp = smtp.secure;
      _usernameController.text = smtp.username;
      _passwordController.text = smtp.password;
      _recipientController.text = smtp.recipientEmail;
    } else {
      // Default SMTP values
      _hostController.text = 'smtp.gmail.com';
      _portController.text = '465';
      _secureSmtp = true;
    }

    setState(() => _isLoading = false);
  }

  Future<void> _saveAllSettings() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    final double salesAmt = double.tryParse(_salesAmountController.text) ?? 0.0;
    final int portVal = int.tryParse(_portController.text) ?? 465;

    // Save profile settings
    final settings = UserSettings(
      empName: _nameController.text.trim(),
      empCode: _codeController.text.trim(),
      division: _divisionController.text.trim(),
      region: _regionController.text.trim(),
      salesAmount: salesAmt,
      themeMode: 'system', // Default system theme
      autoEmailEnabled: _autoEmail,
      emailSendDay: _sendDay,
    );
    await SettingsService.saveSettings(settings);

    // Save SMTP settings
    final smtp = SmtpConfig(
      host: _hostController.text.trim(),
      port: portVal,
      secure: _secureSmtp,
      username: _usernameController.text.trim(),
      password: _passwordController.text,
      recipientEmail: _recipientController.text.trim(),
    );
    await EmailService.saveConfig(smtp);

    setState(() => _isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Settings saved successfully!')),
      );
    }
  }

  Future<void> _testEmailSettings() async {
    if (!_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete the form and save settings first.')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final portVal = int.tryParse(_portController.text) ?? 465;
      final smtp = SmtpConfig(
        host: _hostController.text.trim(),
        port: portVal,
        secure: _secureSmtp,
        username: _usernameController.text.trim(),
        password: _passwordController.text,
        recipientEmail: _recipientController.text.trim(),
      );

      // Create a temporary dummy file to send as attachment
      final tempDir = Directory.systemTemp;
      final tempFile = File('${tempDir.path}/test_connection.txt');
      await tempFile.writeAsString('SMTP configuration verification message from ReportMate.');

      await EmailService.sendEmail(
        config: smtp,
        empName: _nameController.text.trim().isNotEmpty ? _nameController.text.trim() : 'Technician',
        division: _divisionController.text.trim(),
        monthName: 'Test',
        year: 2026,
        filePaths: [tempFile.path],
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Test email sent successfully! Please check recipient inbox.')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Test connection failed: $e'), backgroundColor: Colors.redAccent),
        );
      }
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // --- Profile card ---
                    _buildSectionHeader('Technician Profile', Icons.person),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _nameController,
                              decoration: const InputDecoration(labelText: 'Employee Name'),
                              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _codeController,
                              decoration: const InputDecoration(labelText: 'Employee Code'),
                              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _divisionController,
                              decoration: const InputDecoration(labelText: 'Division'),
                              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _regionController,
                              decoration: const InputDecoration(labelText: 'Default Region'),
                              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _salesAmountController,
                              keyboardType: const TextInputType.numberWithOptions(decimal: true),
                              decoration: const InputDecoration(labelText: 'Monthly Target Sales Amount'),
                              validator: (v) {
                                if (v == null || v.isEmpty) return 'Required';
                                if (double.tryParse(v) == null) return 'Enter a valid number';
                                return null;
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- SMTP Server details ---
                    _buildSectionHeader('SMTP Configuration (Monthly Email Delivery)', Icons.mail),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            TextFormField(
                              controller: _hostController,
                              decoration: const InputDecoration(
                                labelText: 'SMTP Host',
                                hintText: 'smtp.gmail.com',
                              ),
                              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _portController,
                                    keyboardType: TextInputType.number,
                                    decoration: const InputDecoration(
                                      labelText: 'SMTP Port',
                                      hintText: '465',
                                    ),
                                    validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Row(
                                  children: [
                                    const Text('SSL/TLS', style: TextStyle(fontWeight: FontWeight.bold)),
                                    Switch(
                                      value: _secureSmtp,
                                      onChanged: (val) {
                                        setState(() {
                                          _secureSmtp = val;
                                          if (_secureSmtp && _portController.text == '587') {
                                            _portController.text = '465';
                                          } else if (!_secureSmtp && _portController.text == '465') {
                                            _portController.text = '587';
                                          }
                                        });
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _usernameController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                labelText: 'Sender Username / Email',
                                hintText: 'yourname@gmail.com',
                              ),
                              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: true,
                              decoration: const InputDecoration(
                                labelText: 'Sender Password / App Password',
                              ),
                              validator: (v) => v == null || v.isEmpty ? 'Required' : null,
                            ),
                            const SizedBox(height: 12),
                            TextFormField(
                              controller: _recipientController,
                              keyboardType: TextInputType.emailAddress,
                              decoration: const InputDecoration(
                                labelText: 'Recipient Email Address',
                                hintText: 'manager@company.com',
                              ),
                              validator: (v) => v == null || v.trim().isEmpty ? 'Required' : null,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // --- Auto send options ---
                    _buildSectionHeader('Email Auto-Delivery Schedule', Icons.schedule),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          children: [
                            SwitchListTile(
                              title: const Text('Auto-Send Monthly Reports'),
                              subtitle: const Text('Sends zip & excel files in background'),
                              value: _autoEmail,
                              contentPadding: EdgeInsets.zero,
                              onChanged: (val) {
                                setState(() {
                                  _autoEmail = val;
                                });
                              },
                            ),
                            if (_autoEmail) ...[
                              const Divider(),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text('Send Day of Month', style: TextStyle(fontWeight: FontWeight.bold)),
                                  DropdownButton<int>(
                                    value: _sendDay,
                                    onChanged: (val) {
                                      if (val != null) {
                                        setState(() => _sendDay = val);
                                      }
                                    },
                                    items: List.generate(28, (index) => index + 1)
                                        .map((day) => DropdownMenuItem(
                                              value: day,
                                              child: Text('Day $day'),
                                            ))
                                        .toList(),
                                  ),
                                ],
                              ),
                            ]
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Action Buttons
                    ElevatedButton.icon(
                      icon: const Icon(Icons.save),
                      label: const Text('Save Settings'),
                      onPressed: _saveAllSettings,
                    ),
                    const SizedBox(height: 10),
                    OutlinedButton.icon(
                      icon: const Icon(Icons.send),
                      label: const Text('Send Test Email Now'),
                      onPressed: _testEmailSettings,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ],
      ),
    );
  }
}
