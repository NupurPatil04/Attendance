import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smart_attendance/src/features/auth/ui/pages/login_page.dart';
import 'package:smart_attendance/src/features/auth/ui/pages/signup_page.dart';
import 'package:smart_attendance/src/features/auth/ui/widgets/auth_gate.dart';
import '../features/auth/ui/dashboard_page.dart';
import '../features/attendance/ui/attendance_page.dart';
import '../features/attendance/ui/qr_scanner_page.dart';
import '../features/attendance/ui/manager_page.dart';
import '../features/academic/ui/timetable_page.dart';
import '../features/academic/ui/faculty_directory_page.dart';
import '../features/academic/ui/announcements_page.dart';
import '../features/academic/ui/results_upload_page.dart';
import '../features/extra/ui/extra_features_page.dart';

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Smart Attendance',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const AuthGate(),
      routes: {
        '/login': (_) => const LoginPage(),
        '/signup': (_) => const SignupPage(),
        '/dashboard': (_) => const DashboardPage(),
        '/attendance': (_) => const AttendancePage(),
        '/attendance/qr': (_) => const QRScannerPage(),
        '/manager': (_) => const ManagerPage(),
        '/timetable': (_) => const TimetablePage(),
        '/faculty': (_) => const FacultyDirectoryPage(),
        '/announcements': (_) => const AnnouncementsPage(),
        '/results': (_) => const ResultsUploadPage(),
        '/extras': (_) => const ExtraFeaturesPage(),
      },
    );
  }
}
