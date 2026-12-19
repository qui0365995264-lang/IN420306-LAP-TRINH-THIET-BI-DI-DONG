
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../controllers/container_dimension_controller.dart';
import 'page3.dart';

class Page2 extends StatefulWidget {
  const Page2({super.key});

  @override
  State<Page2> createState() => _Page2State();
}

class _Page2State extends State<Page2> {

  // Controller của ô nhập bán kính
  final TextEditingController radiusController =
  TextEditingController();

  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F5FF),

      appBar: AppBar(
        title: const Text('PAGE 2 - PROVIDER'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const Text(
              'QUẢN LÝ KÍCH THƯỚC CONTAINER',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 25),

            // Consumer lắng nghe sự thay đổi từ Provider
            Consumer<ContainerDimensionController>(
              builder: (context, controller, child) {

                return Column(
                  children: [

                    // Hình tròn thay đổi kích thước
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),

                      width: controller.radius * 2,
                      height: controller.radius * 2,

                      decoration: BoxDecoration(
                        color: Colors.indigo,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.indigo.withOpacity(0.25),
                            blurRadius: 15,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: const Center(
                        child: Icon(
                          Icons.star,
                          color: Colors.white,
                          size: 35,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    Text(
                      'Bán kính hiện tại: ${controller.radius.toStringAsFixed(0)} px',

                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Hiển thị thông báo lỗi nếu có
                    if (controller.errorMessage != null)
                      Text(
                        controller.errorMessage!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                  ],
                );
              },
            ),

            const SizedBox(height: 25),

            // Ô nhập bán kính
            TextField(
              controller: radiusController,

              keyboardType: TextInputType.number,

              // Chỉ cho phép nhập ký tự số từ 0 đến 9
              inputFormatters: [
                FilteringTextInputFormatter.digitsOnly,
              ],

              decoration: InputDecoration(
                labelText: 'Nhập bán kính mới',
                hintText: 'Nhập từ 10 đến 200',
                prefixIcon: const Icon(Icons.straighten),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Nút cập nhật
            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton.icon(
                onPressed: () {

                  // Gọi Controller để cập nhật dữ liệu
                  context
                      .read<ContainerDimensionController>()
                      .updateRadius(radiusController.text);
                },

                icon: const Icon(Icons.refresh),

                label: const Text('CẬP NHẬT KÍCH THƯỚC'),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Giá trị hợp lệ: từ 10 đến 200 pixel',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 30),

            // Chuyển sang Page3 bằng MaterialPageRoute
            SizedBox(
              width: double.infinity,
              height: 50,

              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Page3(),
                    ),
                  );
                },

                icon: const Icon(Icons.arrow_forward),

                label: const Text('ĐẾN PAGE 3'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
