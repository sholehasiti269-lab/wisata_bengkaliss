import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'travel_list_screen.dart';
import 'travel_dashboard_screen.dart';
import 'search_screen.dart';
import 'add_destination_screen.dart';
import 'profile_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // List halaman yang akan ditampilkan
  final List<Widget> _screens = [
    const TravelDashboardScreen(), // Index 0
    const SearchScreen(),          // Index 1
    const TravelListScreen(),      // Index 2
    const ProfileScreen(),         // Index 3
    const AddDestinationScreen(),  // Index 4 (Halaman Tambah)
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      // Menampilkan layar berdasarkan index yang dipilih
      body: _screens[_selectedIndex],

      // --- TOMBOL TAMBAH (FAB) ---
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Aksi: Mengarahkan ke AddDestinationScreen (Index 4)
          setState(() {
            _selectedIndex = 4;
          });
        },
        backgroundColor: Colors.black,
        shape: const CircleBorder(),
        elevation: 4,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
      
      // Posisi FAB di tengah bawah dan menempel ke notch
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // --- BOTTOM NAVIGATION BAR ---
      bottomNavigationBar: BottomAppBar(
        padding: EdgeInsets.zero,
        notchMargin: 8.0, 
        shape: const CircularNotchedRectangle(), 
        clipBehavior: Clip.antiAlias,
        child: BottomNavigationBar(
          currentIndex: _selectedIndex == 4 ? 0 : _selectedIndex, // Jika di hal tambah, icon home tetap aktif atau netral
          onTap: _onItemTapped,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          elevation: 0, 
          selectedItemColor: Colors.blueAccent,
          unselectedItemColor: Colors.grey,
          selectedLabelStyle: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.bold,
          ),
          unselectedLabelStyle: TextStyle(fontSize: 12.sp),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.search),
              label: 'Cari',
            ),
            // Spacer untuk memberi ruang pada FAB (Index 2 di list navigasi)
            BottomNavigationBarItem(
              icon: Icon(Icons.list_alt),
              label: 'List',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profil',
            ),
          ],
        ),
      ),
    );
  }
}