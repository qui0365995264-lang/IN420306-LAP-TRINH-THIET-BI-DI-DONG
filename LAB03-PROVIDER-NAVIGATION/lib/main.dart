
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'controllers/container_dimension_controller.dart';
import 'pages/page1.dart';
import 'pages/page2.dart';
import 'pages/page3.dart';

void main() {
  runApp(
    // Khởi tạo Provider để quản lý trạng thái toàn ứng dụng
    ChangeNotifierProvider(
      create: (context) => ContainerDimensionController(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Tên ứng dụng
      title: 'LAB 03 - Provider Navigation',

      // Tắt biểu tượng DEBUG
      debugShowCheckedModeBanner: false,

      // Giao diện Material Design
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
        ),
        useMaterial3: true,
      ),

      // Trang khởi đầu
      initialRoute: '/',

      // Khai báo Named Routes
      routes: {
        '/': (context) => const Page1(),
        '/second': (context) => const Page2(),
        '/third': (context) => const Page3(),
      },
    );
  }
}
