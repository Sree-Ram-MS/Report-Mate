# ReportMate 📋✈️

[![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=flat&logo=Flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-%230175C2.svg?style=flat&logo=Dart&logoColor=white)](https://dart.dev)
[![SQLite / Drift](https://img.shields.io/badge/SQLite-Drift-blue?style=flat&logo=sqlite&logoColor=white)](https://drift.simonbinder.eu)
[![Workmanager](https://img.shields.io/badge/Background-Workmanager-orange?style=flat&logo=android&logoColor=white)](https://pub.dev/packages/workmanager)

**ReportMate** is an offline-first reporting and expense compiler designed for field service technicians, sales representatives, and engineers. It simplifies logging daily complaints, expense receipts, and rejected spare parts, compiles them into structured Excel sheets, archives attachment receipts into a zip file, and automates monthly email submissions in the background.

---

## 🌟 Core Features

### 🛠️ Field Reporting Utilities
- **Service Complaints Log**: Record customer details, problem descriptions, repair resolutions, and technician task times.
- **Expense Ledger & Camera Capture**: Track mileage, food, and lodging expenses. Take pictures of physical receipts directly from the app to attach them to your claims.
- **Rejected Spares Tracker**: Document damaged parts, serial numbers, replacement details, and reasons for item rejection.

### 📊 Automated Document Compiler
- **Excel Spreadsheet Export**: Instantly generate clean, formatted `.xlsx` files containing structured tables of your complaints, expenses, and spares.
- **Automatic Header Injection**: Automatically injects technician profiles, employee codes, region names, sales amounts, and divisions into sheet headers.
- **ZIP Attachment Bundler**: Compresses the expense spreadsheet and all associated receipt photos into a single, light `.zip` archive for easy email delivery.

### ⏰ Background Auto-Email Scheduler
- **Daily Calendar Checker**: Runs a background daemon using Android/iOS **Workmanager** every 24 hours.
- **Auto-Compilation**: Checks if today is your configured "Submit Day." If yes, it gathers all logs for the previous month, compiles the three sheets, zips the expense files, and connects to your SMTP server.
- **SMTP Direct Delivery**: Directly sends compiled reports to managers/finance departments using private SMTP host credentials.

### 🛡️ Local Data Ownership
- **Drift DB**: Powered by **Drift** (a powerful, type-safe SQLite wrapper for Dart) for instant, queryable, offline data storage.
- **Private Credentials**: Secure local storage of SMTP server addresses, ports, SSL configurations, employee credentials, and recipient email lists.

---

## 🛠️ Architecture & Tech Stack

- **UI Framework**: [Flutter](https://flutter.dev) (Material Design 3 system)
- **Local Database**: [Drift (SQLite)](https://pub.dev/packages/drift) with reactive stream queries and automatic migrations.
- **Export Engine**: [Excel](https://pub.dev/packages/excel) package for cell compilation.
- **Compressor**: [Archive](https://pub.dev/packages/archive) package for zip creation.
- **Mailing Engine**: [Mailer](https://pub.dev/packages/mailer) package supporting custom SMTP handshake protocols.
- **Daemon Scheduler**: [Workmanager](https://pub.dev/packages/workmanager) for native background worker threading on Android and iOS.

---

## 🚀 Getting Started & Android Configuration

### Prerequisites
1. **Flutter SDK**: Ensure you have Flutter `3.10.4` or higher installed.
2. **Android SDK**: Android API Level 23 or higher.

### Native Configuration Setup
- **Workmanager Integration**: Requires subclassing `Application` or registering services in `AndroidManifest.xml` for background scheduling.
- **File System / Camera Access**: Camera access permissions configured for snapping receipt photos.

### Setup and Running Instructions

1. Navigate to the project directory:
   ```bash
   cd reportmate
   ```

2. Download package dependencies:
   ```bash
   flutter pub get
   ```

3. **Code Generation (Crucial for DB compilation)**:
   Drift uses builder codegen to compile database models. Run the following command to generate the database schema matching `database_service.dart`:
   ```bash
   flutter pub run build_runner build --delete-conflicting-outputs
   ```

4. Build and deploy to an emulator or connected device:
   ```bash
   flutter run
   ```

5. **SMTP Configuration**:
   Navigate to the **Settings** screen inside the app, configure your SMTP server details (host, port, username, password, target recipient list), set your monthly submit day, and toggle **Enable Auto-Email** to start the background scheduler.
