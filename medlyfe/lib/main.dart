import 'package:flutter/material.dart';
import 'pages/dashboard.dart';
import 'pages/about.dart';
import 'pages/patients_personal_records.dart';
import 'pages/nutrition.dart';
import 'pages/know_more.dart';
import 'pages/calendar_page.dart';
import 'pages/splash_screen.dart';

void main() {
  runApp(const MedLyfeApp());
}

class MedLyfeApp extends StatelessWidget {
  const MedLyfeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MedLyfe',
      theme: ThemeData.light(useMaterial3: true).copyWith(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        scaffoldBackgroundColor: Colors.white,
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontFamily: 'Poppins'),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
