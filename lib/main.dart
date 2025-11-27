import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/auth/home/article_screens.dart';
import 'package:flutter_application_1/screens/auth/home/error_screens.dart';
import 'package:flutter_application_1/screens/auth/home/mood_screen.dart';
import 'package:flutter_application_1/screens/auth/home/mood_stats_screen.dart';
import 'package:flutter_application_1/screens/auth/sign_in_screens.dart';
import 'package:flutter_application_1/screens/auth/sign_up_screens.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ErrorScreens(),
    );
  }
}

