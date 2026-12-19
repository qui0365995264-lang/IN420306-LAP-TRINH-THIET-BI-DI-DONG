
import 'package:flutter/material.dart';

class Page3 extends StatelessWidget {
  const Page3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5FF),

      appBar: AppBar(
        title: const Text('PAGE 3 - TRANG CUỐI'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.check_circle,
                size: 110,
                color: Colors.green,
              ),

              const SizedBox(height: 20),

              const Text(
                'HOÀN THÀNH ĐIỀU HƯỚNG!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),

              const SizedBox(height: 15),

              const Text(
                'Bạn đã truy cập thành công Page3.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton.icon(
                  onPressed: () {

                    // Quay về trang đầu tiên trong ngăn xếp
                    Navigator.popUntil(
                      context,
                      ModalRoute.withName('/'),
                    );
                  },

                  icon: const Icon(Icons.home),

                  label: const Text('QUAY VỀ TRANG CHỦ'),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
