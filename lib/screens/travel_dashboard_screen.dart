import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../models/travel_destination.dart';
import 'travel_detail_screen.dart';

class TravelDashboardScreen extends StatelessWidget {
  const TravelDashboardScreen({super.key});

  static List<TravelDestination> destinations = [
    TravelDestination(
      id: 1,
      name: 'Pantai Selat Baru',
      location: 'Bantan, Bengkalis',
      description: 'Pantai Selat Baru adalah destinasi wisata bahari unggulan...',
      price: 5000,
      imagePath: 'assets/images/pantai_selat_baru.jpg',
      rating: 4.5,
    ),
    TravelDestination(
      id: 2,
      name: 'Pantai Beting Aceh',
      location: 'Rupat, Bengkalis',
      description: 'Pulau Beting Aceh memiliki panorama indah dan unik...',
      price: 10000,
      imagePath: 'assets/images/pantai_beting_aceh.jpg',
      rating: 4.8,
    ),
    TravelDestination(
      id: 2,
      name: 'Pantai lapin',
      location: 'Rupat, Bengkalis',
      description: 'pantai lapin memiliki panorama indah dan unik...',
      price: 10000,
      imagePath: 'assets/images/pantai_lapin.jpeg',
      rating: 4.8,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildSearchBar(),
              _buildCategories(),
              
              // Bagian Populer dengan desain Card Besar
              _buildSectionTitle("Destinasi Populer", showSeeAll: true),
              _buildFeaturedSection(context),

              // Bagian Rekomendasi dengan desain List Tile yang Bersih
              _buildSectionTitle("Rekomendasi Wisata", showSeeAll: false),
              _buildRecommendationList(context),
              
              SizedBox(height: 20.h),
            ],
          ),
        ),
      ),
    );
  }

  // --- HEADER SECTION ---
  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Halo, Traveler! 👋",
                style: TextStyle(fontSize: 14.sp, color: Colors.grey[600]),
              ),
              Text(
                "Welcome Wisata B",
                style: TextStyle(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF2D3436),
                ),
              ),
            ],
          ),
          Container(
            padding: EdgeInsets.all(2.w),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.blueAccent, width: 2),
            ),
            child: CircleAvatar(
              radius: 22.r,
              backgroundImage: const NetworkImage('https://i.pravatar.cc/150'), // Contoh Avatar
            ),
          ),
        ],
      ),
    );
  }

  // --- SEARCH BAR ---
  Widget _buildSearchBar() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.r),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 15, offset: const Offset(0, 5)),
          ],
        ),
        child: TextField(
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search_rounded, color: Colors.blueAccent),
            hintText: "Cari pantai atau pulau...",
            hintStyle: TextStyle(fontSize: 14.sp, color: Colors.grey[400]),
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(vertical: 15.h),
          ),
        ),
      ),
    );
  }

  // --- CATEGORIES (CHIP STYLE) ---
  Widget _buildCategories() {
    List<Map<String, dynamic>> categories = [
      {"icon": Icons.beach_access_rounded, "label": "Pantai"},
      {"icon": Icons.park_rounded, "label": "Hutan"},
      {"icon": Icons.restaurant_rounded, "label": "Kuliner"},
      {"icon": Icons.history_edu_rounded, "label": "Sejarah"},
    ];
    return Container(
      height: 45.h,
      margin: EdgeInsets.only(bottom: 20.h),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Container(
            margin: EdgeInsets.only(right: 12.w),
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            decoration: BoxDecoration(
              color: index == 0 ? Colors.blueAccent : Colors.white,
              borderRadius: BorderRadius.circular(30.r),
              border: Border.all(color: Colors.blueAccent.withOpacity(0.1)),
            ),
            child: Row(
              children: [
                Icon(categories[index]['icon'], 
                     size: 18.sp, 
                     color: index == 0 ? Colors.white : Colors.blueAccent),
                SizedBox(width: 8.w),
                Text(
                  categories[index]['label'],
                  style: TextStyle(
                    fontSize: 13.sp, 
                    fontWeight: FontWeight.w600,
                    color: index == 0 ? Colors.white : Colors.black87
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionTitle(String title, {required bool showSeeAll}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
          ),
          if (showSeeAll)
            Text("Lihat Semua", style: TextStyle(color: Colors.blueAccent, fontSize: 13.sp, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  // --- DESAIN BARU: FEATURED (HORIZONTAL CARD BESAR) ---
  Widget _buildFeaturedSection(BuildContext context) {
    return SizedBox(
      height: 250.h,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.only(left: 20.w, bottom: 10.h),
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final travel = destinations[index];
          return GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => TravelDetailScreen(destination: travel))),
            child: Container(
              width: 280.w,
              margin: EdgeInsets.only(right: 20.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.r),
                image: DecorationImage(image: AssetImage(travel.imagePath), fit: BoxFit.cover),
              ),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25.r),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [Colors.black.withOpacity(0.8), Colors.transparent],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20.h,
                    left: 20.w,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                          decoration: BoxDecoration(color: Colors.blueAccent, borderRadius: BorderRadius.circular(10.r)),
                          child: Text("Rp ${travel.price}", style: TextStyle(color: Colors.white, fontSize: 12.sp, fontWeight: FontWeight.bold)),
                        ),
                        SizedBox(height: 8.h),
                        Text(travel.name, style: TextStyle(color: Colors.white, fontSize: 18.sp, fontWeight: FontWeight.bold)),
                        Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.white70, size: 14.sp),
                            Text(" ${travel.location}", style: TextStyle(color: Colors.white70, fontSize: 12.sp)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // --- DESAIN BARU: RECOMMENDATION (HORIZONTAL LIST KECIL / CLEAN LIST) ---
  Widget _buildRecommendationList(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      itemCount: destinations.length,
      itemBuilder: (context, index) {
        final travel = destinations[index];
        return GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => TravelDetailScreen(destination: travel))),
          child: Container(
            margin: EdgeInsets.only(bottom: 15.h),
            padding: EdgeInsets.all(12.w),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20.r),
              border: Border.all(color: Colors.black.withOpacity(0.05)),
            ),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15.r),
                  child: Image.asset(travel.imagePath, width: 85.w, height: 85.h, fit: BoxFit.cover),
                ),
                SizedBox(width: 15.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(travel.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp)),
                      SizedBox(height: 5.h),
                      Row(
                        children: [
                          Icon(Icons.star_rounded, color: Colors.orange, size: 18.sp),
                          Text(" ${travel.rating}", style: TextStyle(fontSize: 13.sp, fontWeight: FontWeight.w600)),
                          Text(" • Bengkalis", style: TextStyle(fontSize: 13.sp, color: Colors.grey)),
                        ],
                      ),
                      SizedBox(height: 5.h),
                      Text("Lihat detail wisata >", style: TextStyle(color: Colors.blueAccent, fontSize: 12.sp, fontWeight: FontWeight.w600)),
                    ],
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