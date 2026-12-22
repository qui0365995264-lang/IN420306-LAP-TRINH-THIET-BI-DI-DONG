
import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';

void main() {
  // Điểm bắt đầu chạy ứng dụng Flutter
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'LAB04 REST API',

      // Cấu hình giao diện chung
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6C63FF),
        ),
      ),

      // Màn hình đầu tiên khi mở ứng dụng
      home: const WelcomeScreen(),
    );
  }
}
