import 'package:flutter/material.dart';
import '../../models/app_models.dart';
import 'user_dashboard.dart';
import 'user_selection_result.dart';
import 'user_selection_track.dart';
import 'user_documents.dart';

class UserShell extends StatefulWidget {
  final Account account;
  final StudentRecord student;
  final VoidCallback onLogout;
  final Function(StudentRecord) onUpdateStudent;

  const UserShell({
    super.key,
    required this.account,
    required this.student,
    required this.onLogout,
    required this.onUpdateStudent,
  });

  @override
  State<UserShell> createState() => _UserShellState();
}

class _UserShellState extends State<UserShell> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      UserDashboard(student: widget.student, account: widget.account),
      const Center(child: Text("Profil - Fitur Biodata dalam pengembangan")),
      UserSelectionTrack(
        student: widget.student,
        onSelectTrack: (track) {
          widget.student.track = track;
          widget.onUpdateStudent(widget.student);
        },
      ),
      const Center(child: Text("Pembayaran - Silakan hubungi bagian keuangan")),
      UserDocuments(student: widget.student),
      UserSelectionResult(student: widget.student),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D1B2A),
        title: const Text("UNR Student Portal", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(onPressed: widget.onLogout, icon: const Icon(Icons.logout, size: 20)),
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
                backgroundColor: Colors.blue,
                child: Text(widget.account.avatar, style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            _buildDrawerItem(0, Icons.dashboard, "Dashboard"),
            _buildDrawerItem(1, Icons.person, "Profil"),
            _buildDrawerItem(2, Icons.map, "Jalur Seleksi"),
            _buildDrawerItem(3, Icons.payments, "Pembayaran"),
            _buildDrawerItem(4, Icons.file_present, "Dokumen Saya"),
            _buildDrawerItem(5, Icons.emoji_events, "Hasil Seleksi"),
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
      title: Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold)),
      onTap: () {
        setState(() => _selectedIndex = index);
        Navigator.pop(context);
      },
    );
  }
}
