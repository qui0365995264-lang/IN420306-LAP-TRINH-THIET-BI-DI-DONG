
import 'package:flutter/material.dart';

import '../widgets/transport_tabs.dart';
import '../widgets/user_form.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'PHƯƠNG TIỆN DI CHUYỂN',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),

          const SizedBox(height: 15),

          // Khu vực TabBar và TabBarView
          const TransportTabs(),

          const SizedBox(height: 25),

          const Divider(),

          const SizedBox(height: 15),

          const Text(
            'FORM THÔNG TIN CÁ NHÂN',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),

          const SizedBox(height: 15),

          // Form nhập thông tin
          const UserForm(),
        ],
      ),
    );
  }
}
