import 'package:flutter/material.dart';
import '../../models/app_models.dart';
import 'admin_pmb_dashboard.dart';
import 'admin_selection.dart';
import 'admin_ranking.dart';

class AdminShell extends StatefulWidget {
  final Account account;
  final List<StudentRecord> students;
  final VoidCallback onLogout;
  final Function(List<StudentRecord>) onUpdateStudents;

  const AdminShell({
    super.key,
    required this.account,
    required this.students,
    required this.onLogout,
    required this.onUpdateStudents,
  });

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      AdminPMBDashboard(students: widget.students),
      AdminSelection(
        students: widget.students,
        onUpdateScore: (id, scores) {
          final updated = widget.students.map((s) {
            if (s.tempId == id) {
              s.scores.exam = scores['exam']!;
              s.scores.report = scores['report']!;
              s.scores.achievement = scores['achievement']!;
              s.scores.finalScore = (s.scores.exam * 0.5) + (s.scores.report * 0.3) + (s.scores.achievement * 0.2);
            }
            return s;
          }).toList();
          widget.onUpdateStudents(updated);
        },
        onUpdateSelection: (id, status) {
          final updated = widget.students.map((s) {
            if (s.tempId == id) s.selectionStatus = status;
            return s;
          }).toList();
          widget.onUpdateStudents(updated);
        },
      ),
      AdminRanking(students: widget.students),
      const Center(child: Text("Students List - In Development")),
      const Center(child: Text("BAAK Portal Log - In Development")),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        title: const Text("UNR Admin Portal", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: widget.onLogout,
            icon: const Icon(Icons.logout, size: 20),
            tooltip: "Logout",
          ),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFF0D1B2A)),
              accountName: Text(widget.account.name),
              accountEmail: Text(widget.account.email),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.amber,
                child: Text(widget.account.avatar, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            _buildDrawerItem(0, Icons.dashboard, "PMB Dashboard"),
            _buildDrawerItem(1, Icons.how_to_reg, "Seleksi"),
            _buildDrawerItem(2, Icons.emoji_events, "Ranking"),
            _buildDrawerItem(3, Icons.people, "Daftar Mahasiswa"),
            _buildDrawerItem(4, Icons.history, "Portal Log"),
          ],
        ),
      ),
      body: pages[_selectedIndex],
    );
  }

  Widget _buildDrawerItem(int index, IconData icon, String title) {
    return ListTile(
      selected: _selectedIndex == index,
      leading: Icon(icon),
      title: Text(title, style: const TextStyle(fontSize: 13)),
      onTap: () {
        setState(() => _selectedIndex = index);
        Navigator.pop(context);
      },
    );
  }
}
