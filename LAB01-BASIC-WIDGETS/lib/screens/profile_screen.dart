
import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:image_picker/image_picker.dart';

import '../widgets/profile_infor_item.dart';

// Màn hình hồ sơ cá nhân
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Bộ chọn ảnh
  final ImagePicker _picker = ImagePicker();

  // Ảnh đại diện được chọn
  File? _image;

  // Hàm chọn ảnh từ thư viện
  Future<void> _pickImage() async {
    try {
      final XFile? pickedFile = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1200,
      );

      // Người dùng không chọn ảnh
      if (pickedFile == null) return;

      // Cập nhật ảnh đại diện
      setState(() {
        _image = File(pickedFile.path);
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Không thể chọn ảnh. Vui lòng thử lại!'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),

      // Thanh tiêu đề
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'HỒ SƠ CÁ NHÂN',
          style: TextStyle(
            color: Color(0xFF1E293B),
            fontSize: 17,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            // PHẦN ẢNH ĐẠI DIỆN VÀ TIÊU ĐỀ
            SizedBox(
              height: 265,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Nền xanh
                  Container(
                    width: double.infinity,
                    height: 205,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF2563EB),
                          Color(0xFF1D4ED8),
                          Color(0xFF1E40AF),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(35),
                        bottomRight: Radius.circular(35),
                      ),
                    ),
                    child: const Column(
                      children: [
                        SizedBox(height: 25),
                        Text(
                          'Xin chào!',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Chào mừng đến với hồ sơ của tôi',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Ảnh đại diện và nút cập nhật
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Stack(
                        children: [
                          // Ảnh đại diện
                          Container(
                            width: 130,
                            height: 130,
                            padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(
                                    alpha: 0.15,
                                  ),
                                  blurRadius: 15,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: _image != null
                                  ? Image.file(
                                _image!,
                                width: 120,
                                height: 120,
                                fit: BoxFit.cover,
                              )
                                  : Container(
                                color: const Color(0xFFEFF6FF),
                                child: const Icon(
                                  Icons.person,
                                  size: 75,
                                  color: Color(0xFF2563EB),
                                ),
                              ),
                            ),
                          ),

                          // Nút camera
                          Positioned(
                            bottom: 3,
                            right: 3,
                            child: GestureDetector(
                              onTap: _pickImage,
                              child: Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2563EB),
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: Colors.white,
                                    width: 3,
                                  ),
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  color: Colors.white,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // HỌ TÊN VÀ NGÀNH HỌC
            const SizedBox(height: 15),

            const Text(
              'TRẦN MINH QUÍ',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E293B),
              ),
            ),

            const SizedBox(height: 7),

            const Text(
              'Sinh viên Công nghệ thông tin',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF64748B),
              ),
            ),

            const SizedBox(height: 20),

            // NÚT CẬP NHẬT ẢNH
            OutlinedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.add_a_photo),
              label: const Text('Cập nhật ảnh đại diện'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF2563EB),
                side: const BorderSide(
                  color: Color(0xFF2563EB),
                ),
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 25),

            // THẺ THÔNG TIN CÁ NHÂN
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(
                        left: 18,
                        top: 20,
                        bottom: 8,
                      ),
                      child: Text(
                        'THÔNG TIN CÁ NHÂN',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2563EB),
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),

                    const ProfileInfoItem(
                      icon: Icons.email_outlined,
                      title: 'Email',
                      content: 'example@gmail.com',
                    ),

                    const Divider(height: 1, indent: 18, endIndent: 18),

                    const ProfileInfoItem(
                      icon: Icons.phone_outlined,
                      title: 'Điện thoại',
                      content: '0123 456 789',
                    ),

                    const Divider(height: 1, indent: 18, endIndent: 18),

                    const ProfileInfoItem(
                      icon: Icons.location_on_outlined,
                      title: 'Địa chỉ',
                      content: 'Đồng Tháp, Việt Nam',
                    ),

                    const Divider(height: 1, indent: 18, endIndent: 18),

                    const ProfileInfoItem(
                      icon: Icons.school_outlined,
                      title: 'Trường học',
                      content: 'Đại học Đồng Tháp',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            // NÚT LIÊN HỆ
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Cảm ơn bạn đã quan tâm!'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.mail_outline),
                  label: const Text(
                    'LIÊN HỆ VỚI TÔI',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              '© 2026 - Personal Profile',
              style: TextStyle(
                color: Color(0xFF94A3B8),
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
