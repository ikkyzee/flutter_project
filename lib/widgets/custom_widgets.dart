// File: lib/widgets/custom_widgets.dart (Requirement 10, 14)

import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget { // Requirement 14
  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  const InfoCard({super.key, required this.icon, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card( // Requirement 26
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Theme.of(context).primaryColor),
        title: Text(text, style: Theme.of(context).textTheme.bodyLarge),
        onTap: onTap,
      ),
    );
  }
}

class SkillItem extends StatelessWidget {
  final String skillName;
  final String description; // <--- 1. Tambahkan variabel
  final double level;
  final IconData icon;

  const SkillItem({
    super.key,
    required this.skillName,
    required this.description, // <--- 2. Wajib diisi
    required this.level,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15), // Perbaikan shadow halus
            blurRadius: 8,
            offset: const Offset(2, 4),
          )
        ],
      ),
      padding: const EdgeInsets.all(12), // <--- Tambahkan padding agar tidak mepet
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 32, color: Theme.of(context).colorScheme.secondary),
          const SizedBox(height: 8),
          
          Text(skillName, style: const TextStyle(fontWeight: FontWeight.bold)),
          
          // --- KODE BARU: Menampilkan Deskripsi Singkat ---
          const SizedBox(height: 4),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10, // Ukuran kecil
              color: Theme.of(context).textTheme.bodySmall?.color, // Warna abu-abu otomatis
            ),
            maxLines: 2, // Maksimal 2 baris agar tidak overflow
            overflow: TextOverflow.ellipsis,
          ),
          // -----------------------------------------------

          const SizedBox(height: 8),
          LinearProgressIndicator( // Hapus padding horizontal di sini karena parent container sudah ada padding
            value: level,
            backgroundColor: Colors.grey[300],
            color: Theme.of(context).primaryColor,
            minHeight: 6,
            borderRadius: BorderRadius.circular(4),
          )
        ],
      ),
    );
  }
}