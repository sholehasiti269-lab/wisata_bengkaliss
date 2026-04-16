import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  // 1. Siapkan Sumber Data (Biasanya dari API atau Database)
  final List<Map<String, String>> _allDestinations = [
    {"title": "Pantai Selat Baru", "location": "Bantan, Bengkalis"},
    {"title": "Pantai Beting Aceh", "location": "Rupat Utara, Bengkalis"},
    {"title": "Hutan Mangrove", "location": "Bengkalis Kota"},
    {"title": "Pulau Rupat", "location": "Rupat, Bengkalis"},
  ];

  // 2. Variabel untuk menampung hasil filter
  List<Map<String, String>> _foundDestinations = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    // Di awal, jangan tampilkan apa-apa atau tampilkan semua (tergantung selera)
    _foundDestinations = []; 
    super.initState();
  }

  // 3. Fungsi Logika Pencarian
  void _runFilter(String enteredKeyword) {
    List<Map<String, String>> results = [];
    if (enteredKeyword.isEmpty) {
      results = []; // Kosongkan jika teks dihapus
    } else {
      results = _allDestinations
          .where((user) =>
              user["title"]!.toLowerCase().contains(enteredKeyword.toLowerCase()) ||
              user["location"]!.toLowerCase().contains(enteredKeyword.toLowerCase()))
          .toList();
    }

    setState(() {
      _foundDestinations = results;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text("Cari Destinasi", style: TextStyle(color: Colors.black, fontSize: 18.sp, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // --- KOLOM INPUT PENCARIAN ---
          Container(
            padding: EdgeInsets.all(20.w),
            color: Colors.white,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: TextField(
                controller: _searchController,
                onChanged: (value) => _runFilter(value), // Panggil filter saat mengetik
                autofocus: true,
                decoration: InputDecoration(
                  hintText: "Cari Wisata...",
                  hintStyle: TextStyle(fontSize: 14.sp),
                  border: InputBorder.none,
                  icon: const Icon(Icons.search, color: Colors.blueAccent),
                  suffixIcon: _searchController.text.isNotEmpty 
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _searchController.clear();
                          _runFilter("");
                        },
                      ) 
                    : null,
                ),
              ),
            ),
          ),
          
          Expanded(
            child: _searchController.text.isEmpty 
              ? _buildRecentSearchBody() // Tampilan awal (History)
              : _buildSearchResultBody(), // Tampilan hasil cari
          ),
        ],
      ),
    );
  }

  // Tampilan saat user belum mengetik (History & Rekomendasi)
  Widget _buildRecentSearchBody() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
          Text("Rekomendasi Untukmu", style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 15.h),
          _buildSearchSuggestion("Pantai Selat Baru", "Bantan, Bengkalis"),
          _buildSearchSuggestion("Pantai Beting Aceh", "Rupat Utara, Bengkalis"),
        ],
      ),
    );
  }

  // Tampilan saat hasil ditemukan
  Widget _buildSearchResultBody() {
    return _foundDestinations.isNotEmpty
        ? ListView.builder(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            itemCount: _foundDestinations.length,
            itemBuilder: (context, index) => _buildSearchSuggestion(
              _foundDestinations[index]['title']!,
              _foundDestinations[index]['location']!,
            ),
          )
        : Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search_off, size: 80.sp, color: Colors.grey),
                SizedBox(height: 10.h),
                Text("Destinasi tidak ditemukan", style: TextStyle(color: Colors.grey, fontSize: 14.sp)),
              ],
            ),
          );
  }

  Widget _buildSearchSuggestion(String title, String subtitle) {
    return Container(
      margin: EdgeInsets.only(bottom: 15.h),
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15.r),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Container(
            height: 50.h, width: 50.h,
            decoration: BoxDecoration(color: Colors.blueAccent.withOpacity(0.1), borderRadius: BorderRadius.circular(10.r)),
            child: const Icon(Icons.location_on, color: Colors.blueAccent),
          ),
          SizedBox(width: 15.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
              Text(subtitle, style: TextStyle(color: Colors.grey, fontSize: 12.sp)),
            ],
          ),
          const Spacer(),
          const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        ],
      ),
    );
  }
}