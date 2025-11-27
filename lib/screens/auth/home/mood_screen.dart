import 'package:flutter/material.dart';
class MoodScreen extends StatelessWidget {
  const MoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// 🔹 BACKGROUND IMAGE (full screen)
          Positioned.fill(
            child: Image.asset(
              'assets/mood-tracker.png',   // gambar utama screen
              fit: BoxFit.cover,
            ),
          ),

          /// 🔹 BUTTON FILTER (lingkaran kecil di tengah)
          Positioned(
            // top: 490, 
            bottom: 390,   
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MoodScreen(),
                    ),
                  );
                },
                child: Container(
                  width: 85,
                  height: 85,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(0xFF4A2E1A),   // warna coklat tombol (ambil dari desain)
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/filter-icon.png', // ikon slider putih kamu
                      width: 100,
                      height: 100,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
