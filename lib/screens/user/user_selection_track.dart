import 'package:flutter/material.dart';
import '../../models/app_models.dart';

class UserSelectionTrack extends StatelessWidget {
  final StudentRecord student;
  final Function(AdmissionTrack) onSelectTrack;

  const UserSelectionTrack({super.key, required this.student, required this.onSelectTrack});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Jalur Seleksi Pendaftaran", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
          const Text("Pilih jalur yang sesuai dengan kualifikasi Anda.", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: MediaQuery.of(context).size.width > 800 ? 2 : 1,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 2,
            children: [
              _buildTrackCard(AdmissionTrack.mandiri, "Jalur Mandiri", "Seleksi berdasarkan ujian tulis UNR.", Icons.edit_document),
              _buildTrackCard(AdmissionTrack.prestasi, "Jalur Prestasi", "Seleksi berdasarkan prestasi akademik/non-akademik.", Icons.emoji_events),
              _buildTrackCard(AdmissionTrack.kerjasama, "Jalur Kerjasama", "Khusus bagi institusi mitra UNR.", Icons.handshake),
              _buildTrackCard(AdmissionTrack.internasional, "Jalur Internasional", "Untuk pendaftar warga negara asing.", Icons.public),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTrackCard(AdmissionTrack track, String title, String desc, IconData icon) {
    bool isSelected = student.track == track;
    return InkWell(
      onTap: () => onSelectTrack(track),
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? Colors.blue : Colors.grey[200]!, width: isSelected ? 2 : 1),
          boxShadow: isSelected ? [BoxShadow(color: Colors.blue.withOpacity(0.1), blurRadius: 20)] : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: isSelected ? Colors.blue : Colors.grey),
                if (isSelected) const Icon(Icons.check_circle, color: Colors.blue, size: 20),
              ],
            ),
            const Spacer(),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
            const SizedBox(height: 4),
            Text(desc, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
