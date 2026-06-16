import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class AdminSelection extends StatefulWidget {
  final List<StudentRecord> students;
  final Function(String, Map<String, double>) onUpdateScore;
  final Function(String, SelectionStatus) onUpdateSelection;

  const AdminSelection({
    super.key,
    required this.students,
    required this.onUpdateScore,
    required this.onUpdateSelection,
  });

  @override
  State<AdminSelection> createState() => _AdminSelectionState();
}

class _AdminSelectionState extends State<AdminSelection> {
  StudentRecord? selectedStudent;
  final TextEditingController examController = TextEditingController();
  final TextEditingController reportController = TextEditingController();
  final TextEditingController achieveController = TextEditingController();

  void _selectStudent(StudentRecord student) {
    setState(() {
      selectedStudent = student;
      examController.text = student.scores.exam.toString();
      reportController.text = student.scores.report.toString();
      achieveController.text = student.scores.achievement.toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Row(
        children: [
          // Sidebar Daftar Mahasiswa
          Container(
            width: 350,
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(right: BorderSide(color: Colors.grey[200]!)),
            ),
            child: Column(
              children: [
                _buildSearchHeader(),
                Expanded(
                  child: ListView.separated(
                    itemCount: widget.students.length,
                    separatorBuilder: (context, index) => Divider(height: 1, color: Colors.grey[50]),
                    itemBuilder: (context, index) {
                      final s = widget.students[index];
                      bool isSel = selectedStudent?.tempId == s.tempId;
                      return ListTile(
                        onTap: () => _selectStudent(s),
                        selected: isSel,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        leading: CircleAvatar(
                          backgroundColor: isSel ? Colors.black : Colors.blue[50],
                          child: Text(s.avatar, style: TextStyle(color: isSel ? Colors.white : Colors.blue, fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                        title: Text(s.name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900)),
                        subtitle: Text("${s.track.name.toUpperCase()} · ${s.tempId}", style: const TextStyle(fontSize: 10)),
                        trailing: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(s.scores.finalScore.toStringAsFixed(1), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                            _buildMiniStatus(s.selectionStatus),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          // Panel Editor Skor
          Expanded(
            child: Container(
              color: const Color(0xFFF8FAFC),
              child: selectedStudent == null
                  ? _buildEmptyState()
                  : SingleChildScrollView(
                      padding: const EdgeInsets.all(40),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildStudentProfileHeader(),
                          const SizedBox(height: 40),
                          _buildScoringForm(),
                          const SizedBox(height: 40),
                          _buildSelectionActions(),
                        ],
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: TextField(
        decoration: InputDecoration(
          hintText: "Cari Pendaftar...",
          hintStyle: const TextStyle(fontSize: 13),
          prefixIcon: const Icon(Icons.search, size: 20),
          filled: true,
          fillColor: Colors.grey[50],
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
        ),
      ),
    );
  }

  Widget _buildMiniStatus(SelectionStatus status) {
    Color color = Colors.grey;
    if (status == SelectionStatus.lulus) color = Colors.teal;
    if (status == SelectionStatus.cadangan) color = Colors.amber;
    if (status == SelectionStatus.tidakLulus) color = Colors.red;
    return Text(status.name.toUpperCase(), style: TextStyle(color: color, fontSize: 8, fontWeight: FontWeight.w900));
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.person_search, size: 80, color: Colors.grey[200]),
          const SizedBox(height: 16),
          const Text("Pilih pendaftar untuk mulai penilaian", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildStudentProfileHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(selectedStudent!.name, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900)),
            Text("${selectedStudent!.faculty} · ${selectedStudent!.program}", style: TextStyle(fontSize: 16, color: Colors.grey[500])),
          ],
        ),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey[100]!)),
          child: Column(
            children: [
              const Text("FINAL SCORE", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
              Text(selectedStudent!.scores.finalScore.toStringAsFixed(2), style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w900, color: Colors.blue)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildScoringForm() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), border: Border.all(color: Colors.grey[100]!)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Penilaian Komponen Akademik", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
          const SizedBox(height: 24),
          Row(
            children: [
              _buildScoreField("Exam Score (50%)", examController, Colors.blue),
              const SizedBox(width: 20),
              _buildScoreField("Report Score (30%)", reportController, Colors.teal),
              const SizedBox(width: 20),
              _buildScoreField("Achievement (20%)", achieveController, Colors.purple),
            ],
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton(
              onPressed: () {
                widget.onUpdateScore(selectedStudent!.tempId, {
                  'exam': double.tryParse(examController.text) ?? 0,
                  'report': double.tryParse(reportController.text) ?? 0,
                  'achievement': double.tryParse(achieveController.text) ?? 0,
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D1B2A),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text("Simpan & Hitung Ulang Skor", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScoreField(String label, TextEditingController controller, Color color) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey)),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
            decoration: InputDecoration(
              filled: true,
              fillColor: color.withOpacity(0.05),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSelectionActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Penetapan Status Kelulusan", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
        const SizedBox(height: 16),
        Row(
          children: [
            _buildSelectionBtn(SelectionStatus.lulus, "Lulus Seleksi", Icons.check_circle, Colors.teal),
            const SizedBox(width: 16),
            _buildSelectionBtn(SelectionStatus.cadangan, "Cadangan", Icons.history, Colors.amber),
            const SizedBox(width: 16),
            _buildSelectionBtn(SelectionStatus.tidakLulus, "Tidak Lulus", Icons.cancel, Colors.red),
          ],
        ),
      ],
    );
  }

  Widget _buildSelectionBtn(SelectionStatus status, String label, IconData icon, Color color) {
    bool isSel = selectedStudent?.selectionStatus == status;
    return Expanded(
      child: InkWell(
        onTap: () => widget.onUpdateSelection(selectedStudent!.tempId, status),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 24),
          decoration: BoxDecoration(
            color: isSel ? color : Colors.white,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isSel ? color : Colors.grey[200]!),
          ),
          child: Column(
            children: [
              Icon(icon, color: isSel ? Colors.white : color),
              const SizedBox(height: 8),
              Text(label, style: TextStyle(color: isSel ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 13)),
            ],
          ),
        ),
      ),
    );
  }
}
