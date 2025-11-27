import 'package:flutter/material.dart';
import 'package:flutter_application_1/themes/app_colors.dart';

class MoodStatsScreen extends StatelessWidget {
  const MoodStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/mood-stats.png',   
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 50, 
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {},
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.circleColor, 
                  ),
                  child: Center(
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
        ],
      ),
    );
  }
}
