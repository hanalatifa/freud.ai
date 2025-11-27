import 'package:flutter/material.dart';

class MoodStatsScreen extends StatelessWidget {
  const MoodStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🔹 BACKGROUND IMAGE (full layout)
          Positioned.fill(
            child: Image.asset(
              'assets/mood-stats.png',   
              fit: BoxFit.cover,
            ),
          ),

          /// 🔹 FLOATING ADD BUTTON (+)
          Positioned(
            bottom: 50, // sesuaikan dengan desain
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  // Arahkan ke halaman selanjutnya jika ada
                  // Navigator.push(context, MaterialPageRoute(builder: (_) => NextScreen()));
                },
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF8AAF53), // warna hijau dari gambar
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.add,
                      size: 45,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),

          /// 🔹 BOTTOM NAV OVERLAY (jika bagian bawah gambar tidak menutup layar)
          // Kalau background sudah full + ada bottom nav dalam gambar, bagian ini tidak perlu
        ],
      ),
    );
  }
}
