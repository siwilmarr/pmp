import 'package:flutter/material.dart';
import 'models/app_models.dart';
import 'screens/auth/auth_screen.dart';
import 'screens/admin/admin_shell.dart';
import 'screens/user/user_shell.dart';

void main() {
  runApp(const UNRAdmissionApp());
}

class UNRAdmissionApp extends StatelessWidget {
  const UNRAdmissionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UNR Admission System',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D1B2A),
          primary: const Color(0xFF0D1B2A),
        ),
        useMaterial3: true,
        fontFamily: 'Inter',
      ),
      home: const MainRouter(),
    );
  }
}

class MainRouter extends StatefulWidget {
  const MainRouter({super.key});

  @override
  State<MainRouter> createState() => _MainRouterState();
}

class _MainRouterState extends State<MainRouter> {
  Account? currentAccount;
  
  // App State Data
  List<StudentRecord> students = [
    StudentRecord(
      tempId: "REG-24081",
      name: "Rian Hidayat",
      email: "rian@gmail.com",
      phone: "081299887711",
      faculty: "Engineering",
      program: "Teknik Informatika",
      registeredAt: "11 Jun 2024",
      avatar: "RH",
      track: AdmissionTrack.mandiri,
      scores: StudentScores(exam: 82, report: 85, achievement: 70, finalScore: 80.5),
    ),
    StudentRecord(
      tempId: "REG-24082",
      npm: "UNR-2026-00842",
      name: "Siti Aminah",
      email: "siti@gmail.com",
      phone: "085711223344",
      faculty: "Medicine",
      program: "Farmasi",
      registeredAt: "12 Jun 2024",
      status: StudentStatus.complete,
      avatar: "SA",
      track: AdmissionTrack.prestasi,
      selectionStatus: SelectionStatus.lulus,
      scores: StudentScores(exam: 0, report: 95, achievement: 98, finalScore: 48.1),
    ),
    StudentRecord(
      tempId: "REG-24083",
      name: "Budi Utomo",
      email: "budi@gmail.com",
      phone: "081900221133",
      faculty: "Economy",
      program: "Akuntansi",
      registeredAt: "14 Jun 2024",
      status: StudentStatus.incomplete,
      avatar: "BU",
      track: AdmissionTrack.mandiri,
      scores: StudentScores(exam: 65, report: 78, achievement: 0, finalScore: 55.9),
    ),
  ];

  void _handleLogin(Account account) {
    setState(() {
      currentAccount = account;
    });
  }

  void _handleLogout() {
    setState(() {
      currentAccount = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (currentAccount == null) {
      return AuthScreen(onLogin: _handleLogin);
    }

    if (currentAccount!.role == 'admin') {
      return AdminShell(
        account: currentAccount!,
        students: students,
        onLogout: _handleLogout,
        onUpdateStudents: (updated) => setState(() => students = updated),
      );
    } else {
      final student = students.firstWhere(
        (s) => s.tempId == currentAccount!.tempId,
        orElse: () => students.first,
      );
      return UserShell(
        account: currentAccount!,
        student: student,
        onLogout: _handleLogout,
        onUpdateStudent: (updated) {
          setState(() {
            int index = students.indexWhere((s) => s.tempId == updated.tempId);
            if (index != -1) students[index] = updated;
          });
        },
      );
    }
  }
}
