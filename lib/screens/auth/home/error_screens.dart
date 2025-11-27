import 'package:flutter/material.dart';
import 'package:flutter_application_1/themes/app_colors.dart';

class ErrorScreens extends StatelessWidget {
  const ErrorScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [

                const SizedBox(height: 30),

                // BACK BUTTON - pakai image
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.brown, width: 2),
                      ),
                      child: Image.asset(
                        "assets/back.png",
                        width: 18,
                        height: 18,
                        color: Colors.brown,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                // ILLUSTRATION IMAGE
                Image.asset(
                  "assets/error.png",
                  width: 350,
                  height: 350,
                ),

                const SizedBox(height: 30),

                // TITLE
                const Text(
                  "No Internet!",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textColor,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "It seems you don't have active internet",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 40),

                // TOP BUTTON (Orange)
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 30,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.newButton,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Text(
                      "Refresh or Try Again",
                      style: TextStyle(
                        color: AppColors.textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // BOTTOM BUTTON (Dark Brown)
                GestureDetector(
                  onTap: () {},
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.textColor,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Center(
                      child: Text(
                        "Refresh or Try Again",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
