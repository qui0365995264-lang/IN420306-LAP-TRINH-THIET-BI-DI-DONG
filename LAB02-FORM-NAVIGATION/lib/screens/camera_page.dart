
import 'package:flutter/material.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({super.key});

  @override
  State<CameraPage> createState() => _CameraPageState();
}

class _CameraPageState extends State<CameraPage> {
  bool _hasTakenPhoto = false;

  void _takePhoto() {
    setState(() {
      _hasTakenPhoto = true;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Đã thực hiện thao tác chụp ảnh mô phỏng!'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'CHỤP ẢNH',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 30),

            Icon(
              _hasTakenPhoto
                  ? Icons.check_circle
                  : Icons.camera_alt,
              size: 120,
              color: _hasTakenPhoto
                  ? Colors.green
                  : Colors.indigo,
            ),

            const SizedBox(height: 20),

            Text(
              _hasTakenPhoto
                  ? 'Bạn đã chụp ảnh thành công!'
                  : 'Nhấn nút bên dưới để chụp ảnh.',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(
              onPressed: _takePhoto,
              icon: const Icon(Icons.camera),
              label: const Text('CHỤP ẢNH'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
              ),
            ),

            const SizedBox(height: 10),

            TextButton(
              onPressed: () {
                setState(() {
                  _hasTakenPhoto = false;
                });
              },
              child: const Text('Làm mới'),
            ),
          ],
        ),
      ),
    );
  }
}
