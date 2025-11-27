import 'package:flutter/material.dart';
import 'package:flutter_application_1/themes/app_colors.dart';
class MoodScreen extends StatelessWidget {
  const MoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/mood-tracker.png',   
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 390,   
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MoodScreen(),
                    ),
                  );
                },
                child: Container(
                  width: 85,
                  height: 85,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.textColor,   
                  ),
                  child: Center(
                    child: Image.asset(
                      'assets/filter-icon.png', 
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
