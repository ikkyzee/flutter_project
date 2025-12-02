// File: lib/models/profile.dart

import 'package:flutter/material.dart';

// Enum untuk mengelola status akademik mahasiswa.
enum MahasiswaStatus { aktif, cuti, lulus } 

// Model data utama yang merepresentasikan profil lengkap user/mahasiswa, termasuk data personal, list keahlian, dan portofolio proyek.
class Profile {
  final String nama;
  final String nim;
  final String jurusan;
  final String email;
  final String telepon;
  final String fotoUrl;
  final String coverFotoUrl;
  final List<String> hobi;
  final List<SkillData> skill;
  final List<PortfolioItem> portfolio;
  final MahasiswaStatus status;

  // Constructor untuk inisialisasi object Profile dengan semua data wajib.
  Profile({
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.email,
    required this.telepon,
    required this.fotoUrl,
    required this.coverFotoUrl,
    required this.hobi,
    required this.skill,
    required this.portfolio,
    required this.status,
  });
}

// Model pendukung untuk mendefinisikan item keahlian (skill) beserta metrik visualnya (level dan icon).
class SkillData {
  final String name;
  final double level;
  final IconData icon;
  final String description;

  SkillData({required this.name, required this.level, required this.icon, required this.description});
}

// Model pendukung untuk item showcase proyek atau portofolio.
class PortfolioItem {
  final String title;
  final String description;
  final String imageUrl;
  final String? projectLink;

  PortfolioItem({
    required this.title,
    required this.description,
    required this.imageUrl,
    this.projectLink,
  });
}