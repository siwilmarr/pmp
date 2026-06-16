import 'package:flutter/material.dart';
import '../../models/app_models.dart';
import '../../constants/app_constants.dart';

class UserDocuments extends StatelessWidget {
  final StudentRecord student;
  const UserDocuments({super.key, required this.student});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Dokumen Pendaftaran", style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
          const Text("Lengkapi seluruh berkas untuk penerbitan NPM otomatis.", style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 32),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: AppConstants.docTypes.length,
            separatorBuilder: (c, i) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final doc = AppConstants.docTypes[index];
              // Simulasi status: Jika docsUploaded >= index+1 maka verified, else missing
              DocStatus status = (student.docsUploaded > index) ? DocStatus.verified : DocStatus.missing;
              
              return Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey[100]!),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: Colors.grey[50], borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.description, color: Colors.blue, size: 20),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(doc['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                          Text(doc['category']!, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                        ],
                      ),
                    ),
                    _buildStatusChip(status),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.black, minimumSize: const Size(60, 32), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                      child: const Text("Upload", style: TextStyle(color: Colors.white, fontSize: 10)),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(DocStatus status) {
    Color color = AppConstants.getDocStatusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
      child: Text(AppConstants.getDocStatusLabel(status), style: TextStyle(color: color, fontSize: 9, fontWeight: FontWeight.bold)),
    );
  }
}
