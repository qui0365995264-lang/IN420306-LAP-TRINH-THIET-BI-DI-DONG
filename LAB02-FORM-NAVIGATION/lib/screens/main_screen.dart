
import 'package:flutter/material.dart';

import 'home_page.dart';
import 'search_page.dart';
import 'camera_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  // Danh sách các trang của BottomNavigationBar
  final List<Widget> _pages = const [
    HomePage(),
    SearchPage(),
    CameraPage(),
  ];

  // Chuyển trang khi nhấn BottomNavigationBar
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Xử lý lựa chọn trong Drawer
  void _onDrawerItemTapped(String title) {
    Navigator.pop(context);

    if (title == 'Chính') {
      setState(() {
        _selectedIndex = 0;
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Bạn đã chọn mục: $title'),
        ),
      );
    }
  }

  // Tạo Drawer
  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const UserAccountsDrawerHeader(
            accountName: Text('TRẦN MINH QUÍ'),
            accountEmail: Text('qui0365995264@gmail.com'),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.person,
                size: 45,
                color: Colors.indigo,
              ),
            ),
            decoration: BoxDecoration(
              color: Colors.indigo,
            ),
          ),

          ListTile(
            leading: const Icon(Icons.inbox),
            title: const Text('Hộp thư'),
            onTap: () => _onDrawerItemTapped('Hộp thư'),
          ),

          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Chính'),
            onTap: () => _onDrawerItemTapped('Chính'),
          ),

          ListTile(
            leading: const Icon(Icons.people),
            title: const Text('Mạng xã hội'),
            onTap: () => _onDrawerItemTapped('Mạng xã hội'),
          ),

          ListTile(
            leading: const Icon(Icons.local_offer),
            title: const Text('Khuyến mãi'),
            onTap: () => _onDrawerItemTapped('Khuyến mãi'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'TRẦN MINH QUÍ',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.indigo,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      // Menu kéo từ cạnh trái
      drawer: _buildDrawer(),

      // Hiển thị trang theo mục đang chọn
      body: _pages[_selectedIndex],

      // Thanh điều hướng dưới cùng
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.camera_alt),
            label: 'Camera',
          ),
        ],
      ),
    );
  }
}
