import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'login_screen.dart'; // Pastikan import ini ada

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // --- HEADER & FOTO PROFIL ---
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(top: 60.h, bottom: 30.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(30.r),
                ),
              ),
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        radius: 50.r,
                        backgroundColor: Colors.blueAccent.withOpacity(0.1),
                        backgroundImage: const NetworkImage(
                          "https://ui-avatars.com/api/?name=Siti+Sholeha",
                        ),
                      ),
                      // Edit Foto Button
                      GestureDetector(
                        onTap: () => _navigateTo(context, "Edit Foto Profil"),
                        child: Container(
                          padding: EdgeInsets.all(5.w),
                          decoration: const BoxDecoration(
                            color: Colors.blueAccent,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.edit, color: Colors.white, size: 16.sp),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15.h),
                  Text(
                    "Siti Sholeha",
                    style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "sholehasiti269@gmail.com",
                    style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25.h),

            // --- MENU PENGATURAN ---
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionTitle("Akun"),
                  _buildMenuItem(
                    context,
                    Icons.person_outline,
                    "Informasi Pribadi",
                    const DetailProfilePage(title: "Informasi Pribadi"),
                  ),
                  _buildMenuItem(
                    context,
                    Icons.notifications_none,
                    "Notifikasi",
                    const DetailProfilePage(title: "Notifikasi"),
                  ),
                  _buildMenuItem(
                    context,
                    Icons.security,
                    "Keamanan",
                    const DetailProfilePage(title: "Keamanan"),
                  ),
                  SizedBox(height: 20.h),
                  _sectionTitle("Lainnya"),
                  _buildMenuItem(
                    context,
                    Icons.help_outline,
                    "Pusat Bantuan",
                    const DetailProfilePage(title: "Pusat Bantuan"),
                  ),
                  _buildMenuItem(
                    context,
                    Icons.info_outline,
                    "Tentang Aplikasi",
                    const DetailProfilePage(title: "Tentang Aplikasi"),
                  ),
                  SizedBox(height: 10.h),

                  // --- TOMBOL KELUAR (UPDATED) ---
                  ListTile(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          title: const Text("Keluar"),
                          content: const Text(
                            "Apakah Anda yakin ingin keluar dari aplikasi?",
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("Batal"),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushAndRemoveUntil(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const LoginScreen(),
                                  ),
                                  (route) => false,
                                );
                              },
                              child: const Text(
                                "Ya, Keluar",
                                style: TextStyle(color: Colors.red),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: const Icon(Icons.logout, color: Colors.red),
                    ),
                    title: Text(
                      "Keluar",
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 100.h),
          ],
        ),
      ),
    );
  }

  // --- WIDGET HELPERS ---

  Widget _sectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: Text(
        title,
        style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildMenuItem(
      BuildContext context, IconData icon, String title, Widget targetPage) {
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blueAccent),
        title: Text(
          title,
          style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w500),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.grey),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => targetPage),
          );
        },
      ),
    );
  }

  void _navigateTo(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetailProfilePage(title: title)),
    );
  }
}

// --- HALAMAN TUJUAN (DUMMY) ---
class DetailProfilePage extends StatelessWidget {
  final String title;
  const DetailProfilePage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title, style: const TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Text("Halaman $title"),
      ),
    );
  }
}