import 'package:flutter/material.dart';
import 'package:flutter_application_1/themes/app_colors.dart';

class ArticleScreens extends StatelessWidget {
  const ArticleScreens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ======================= HEADER =========================
            Container(
              height: 240,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: const BoxDecoration(
                color: AppColors.textColor, // warna coklat
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),
              child: Stack(
                children: [
                  // Back button
                  Positioned(
                    top: 30,
                    left: 0,
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white, width: 2),
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        "assets/back.png",
                        width: 18,
                        height: 18,
                      ),
                    ),
                  ),

                  // Header content
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 25,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "What is Life?",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Ratings & stats
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.white,
                              size: 20,
                            ),
                            const SizedBox(width: 6),
                            const Text(
                              "4.5",
                              style: TextStyle(color: Colors.white),
                            ),
                            const SizedBox(width: 12),

                            const Icon(
                              Icons.remove_red_eye,
                              color: Colors.white,
                              size: 22,
                            ),
                            const SizedBox(width: 6),
                            const Text(
                              "200K",
                              style: TextStyle(color: Colors.white),
                            ),
                            const SizedBox(width: 12),

                            const Icon(
                              Icons.comment,
                              color: Colors.white,
                              size: 20,
                            ),
                            const SizedBox(width: 6),
                            const Text(
                              "23",
                              style: TextStyle(color: Colors.white),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // ======= PROFILE + FOLLOW =======
                        Row(
                          children: [
                            // Avatar custom pakai Container + image sendiri
                            Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: AssetImage('assets/profile.png'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),

                            const Text(
                              "By Johann Liebert",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                              ),
                            ),

                            const Spacer(),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Row(
                                children: const [
                                  Text(
                                    "Follow",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(width: 6),

                                  Icon(
                                    Icons.add,
                                    size: 18,
                                    color: Colors.black,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ======================= CONTENT =========================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "Introduction",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 10),

                  Text(
                    "Lorem Ipsum is simply dummy text of the printing and "
                    "typesetting industry. Lorem Ipsum has been the industry's "
                    "standard dummy text ever since the 1500s.",
                    style: TextStyle(fontSize: 15, height: 1.6),
                  ),

                  SizedBox(height: 25),

                  ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(25)),
                    child: Image(
                      image: AssetImage("assets/article-img.png"),
                      height: 190,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),

                  SizedBox(height: 22),

                  Text(
                    "Why do we use it?",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "It is a long established fact that a reader will be distracted "
                    "by the readable content of a page when looking at its layout.",
                    style: TextStyle(fontSize: 15, height: 1.6),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
