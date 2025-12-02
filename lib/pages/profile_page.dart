// File: lib/pages/profile_page.dart

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../models/profile.dart';
import '../widgets/custom_widgets.dart';

class ProfilePage extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;

  const ProfilePage({super.key, required this.toggleTheme, required this.isDarkMode});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late Profile myProfile;
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    myProfile = Profile(
      nama: "RIZKY ARYA ADITYA",
      nim: "23552011215",
      jurusan: "Teknik Informatika",
      email: "rizkyardit2002@gmail.com",
      telepon: "+62 813-2977-6090",
      fotoUrl: "assets/images/profil.jpg",
      coverFotoUrl: "assets/images/sampul.jpg",
      status: MahasiswaStatus.aktif,
      hobi: ["Gaming", "Movies", "Hiking", "Olahraga", "Ngoding dikit"],
      skill: [
        SkillData(name: "Flutter", level: 0.85, icon: FontAwesomeIcons.mobile, description: "Membuat project Flutter yang interaktif dan responsif"),
        SkillData(name: "UI/UX", level: 0.75, icon: FontAwesomeIcons.paintbrush, description: "Membuat design UI/UX yang menarik"),
        SkillData(name: "Website", level: 0.65, icon: FontAwesomeIcons.globe, description: "Membuat segala jenis situs website"),
        SkillData(name: "Android", level: 0.70, icon: FontAwesomeIcons.android, description: "Membuat aplikasi android menggunakan Android Studio atau sejenisnya"),
        SkillData(name: "Dart", level: 0.90, icon: FontAwesomeIcons.code, description: "Mampu memahami code dart dengan baik"),
        SkillData(name: "Git", level: 0.80, icon: FontAwesomeIcons.github, description: "Aktif dan up to date tentang project terbaru di github"),
      ],
      // Data Portfolio
      portfolio: [
        PortfolioItem(
          title: "Fast Foodie.apk",
          description: "Project 1: Sebuah aplikasi pemesanan makananan secara online berbasis Android Studio",
          imageUrl: "assets/images/android1.jpg", 
          projectLink: "https://github.com/ikkyzee/portofolio",
        ),
        PortfolioItem(
          title: "Foodin Aja.apk",
          description: "Project 2: Sebuah aplikasi buku menu online berbasis Android Studio",
          imageUrl: "assets/images/android2.jpg", 
          projectLink: "https://github.com/ikkyzee/portofolio",
        ),
      ],
    );
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 60),
            _buildIdentitySection(),
            _buildContactSection(),
            const SizedBox(height: 30),
            _buildDynamicContent(),
            const SizedBox(height: 50),
          ],
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: widget.toggleTheme,
        child: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profil'),
          NavigationDestination(icon: Icon(Icons.star_outline), selectedIcon: Icon(Icons.star), label: 'Skills'),
          NavigationDestination(icon: Icon(Icons.videogame_asset_outlined), selectedIcon: Icon(Icons.videogame_asset), label: 'Hobi'),
          NavigationDestination(icon: Icon(Icons.work_outline), selectedIcon: Icon(Icons.work), label: 'Portfolio'),
        ],
      ),
    );
  }

  // -------------------- SECTION DINAMIS -------------------- //

  Widget _buildDynamicContent() {
    final tabContent = [
      ("Tentang Saya", _buildProfileDetailsContent()),
      ("Daftar Kemampuan (Skills)", _buildSkillsSectionContent()),
      ("Kegiatan Favorit (Hobbies)", _buildHobbySectionContent()),
      ("Proyek Saya (Portfolio)", _buildPortfolioContent())
    ];

    final (title, content) = tabContent[_selectedIndex];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
          const Divider(),
          const SizedBox(height: 10),
          content,
        ],
      ),
    );
  }

  Widget _buildProfileDetailsContent() {
    return Column(
      children: [
        _buildSelfDescription(),
        const SizedBox(height: 30),
        _buildFeedbackSection(),
      ],
    );
  }

  Widget _buildSelfDescription() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Halo! Saya Rizky Arya Aditya, seorang mahasiswa Teknik Informatika di Universitas Teknologi Bandung. Sekarang sudah di semester 5 dan tinggal beberapa semester lagi menuju akhir perkuliahan.",
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 10),
          Text(
            "Di waktu luang, saya menikmati Gaming, Movies, Hiking atau Olahraga. Terkadang saya juga iseng membuat proyek sederhana . Tujuan saya adalah membuat aplikasi yang efisien dan bermanfaat.",
            style: TextStyle(fontSize: 16),
          ),
          SizedBox(height: 10),
          Text(
            "Saya berencana untuk menambah ilmu dan pengalaman melalui berbagai latihan dan kompetisi. saya juga akan berusaha untuk menjadi lulusan terbaik. Saya berharap suatu saat nanti bisa menjadi seorang Programmer yang handal dan profesional.",
            style: TextStyle(fontSize: 16),
          )
        ],
      ),
    );
  }

  Widget _buildFeedbackSection() {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text("Kirimkan Saran & Masukkan Anda",
                style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            TextFormField(
              decoration: const InputDecoration(labelText: 'Nama Anda (Opsional)', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextFormField(
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: 'Saran/Masukan untuk Aplikasi',
                border: OutlineInputBorder(),
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Saran terkirim! Terima kasih.')),
                );
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                backgroundColor: Theme.of(context).colorScheme.secondary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Kirim Saran'),
            ),
          ],
        ),
      ),
    );
  }

  // -------------------- HEADER & IDENTITAS -------------------- //

  Widget _buildHeader() {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        // FOTO SAMPUL
        Container(
          height: 400,
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
            color: Theme.of(context).scaffoldBackgroundColor, 
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
            child: Image.asset(
              myProfile.coverFotoUrl, 
              fit: BoxFit.cover, 
              width: double.infinity,
              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey[300],
                child: const Center(child: Icon(Icons.broken_image, size: 50, color: Colors.grey)),
              ),
            ),
          ),
        ),
        
        // Overlay Gelap
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
              color: Colors.black.withOpacity(0.15), 
            ),
          ),
        ),
        
        // Foto Profil
        Positioned(
          bottom: -65,
          child: Stack(
            alignment: Alignment.bottomRight,
            children: [
              CircleAvatar(
                radius: 65,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                child: CircleAvatar(
                  radius: 60, 
                  backgroundImage: AssetImage(myProfile.fotoUrl)
                ),
              ),
              _buildStatusBadge(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIdentitySection() {
    return Column(
      children: [
        Text(myProfile.nama, style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold)),
        Text("${myProfile.nim} • ${myProfile.jurusan}",
            style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey)),
        const SizedBox(height: 8),
        Chip(
          label: Text(myProfile.status.name.toUpperCase()),
          backgroundColor: Colors.green.withOpacity(0.1),
          labelStyle: const TextStyle(color: Colors.green),
        )
      ],
    );
  }

  Widget _buildStatusBadge() {
    final color = myProfile.status == MahasiswaStatus.aktif ? Colors.green : Colors.red;

    return Container(
      width: 25,
      height: 25,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).scaffoldBackgroundColor, width: 3),
      ),
      child: const Center(
        child: Icon(Icons.circle, size: 10, color: Colors.white),
      ),
    );
  }

  // -------------------- SECTION DATA LIST -------------------- //

  Widget _buildContactSection() {
    return Column(
      children: [
        const SizedBox(height: 20),
        InfoCard(icon: Icons.email, text: myProfile.email),
        InfoCard(icon: Icons.phone, text: myProfile.telepon),
        const InfoCard(icon: FontAwesomeIcons.instagram, text: '@Ikkyzee_'),
        const InfoCard(icon: FontAwesomeIcons.facebook, text: 'Rizkyy Arya Aditya'),
      ],
    );
  }

  Widget _buildSkillsSectionContent() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 1.1,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: myProfile.skill.length,
      itemBuilder: (context, index) {
        final skill = myProfile.skill[index];
        return SkillItem(
          skillName: skill.name, 
          level: skill.level, 
          icon: skill.icon, 
          description: skill.description,
        );
      },
    );
  }

  Widget _buildHobbySectionContent() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: myProfile.hobi.length,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            leading: const Icon(Icons.check_circle_outline, color: Colors.teal),
            title: Text(myProfile.hobi[index]),
          ),
        );
      },
    );
  }

  // --- BAGIAN YANG SUDAH DIPERBAIKI (Bayangan Custom) ---
  Widget _buildPortfolioContent() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: myProfile.portfolio.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.8, 
      ),
      itemBuilder: (context, index) {
        final item = myProfile.portfolio[index];

        // Menggunakan Container + BoxShadow manual
        return Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.15), // Efek bayangan
                blurRadius: 8,
                offset: const Offset(2, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // BAGIAN GAMBAR
                Expanded(
                  flex: 2, 
                  child: Image.asset(
                    item.imageUrl,
                    fit: BoxFit.cover, 
                    width: double.infinity,
                    errorBuilder: (ctx, error, stack) => Container(
                      color: Colors.grey[200],
                      child: const Center(child: Icon(Icons.image, color: Colors.grey)),
                    ),
                  ),
                ),
                
                // BAGIAN DESKRIPSI
                Expanded(
                  flex: 1, 
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.description,
                          style: TextStyle(fontSize: 10, color: Colors.grey[700]),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}