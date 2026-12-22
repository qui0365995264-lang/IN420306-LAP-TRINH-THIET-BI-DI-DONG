
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/loading_widget.dart';
import 'welcome_screen.dart';

class FactScreen extends StatefulWidget {
  final String userName;

  const FactScreen({
    super.key,
    required this.userName,
  });

  @override
  State<FactScreen> createState() => _FactScreenState();
}

class _FactScreenState extends State<FactScreen> {
  final ApiService _apiService = ApiService();

  String _fact = '';
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();

    // Tự động gọi API khi mở màn hình
    _loadFact();
  }

  // Gọi API lấy dữ liệu Cat Fact
  Future<void> _loadFact() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final result = await _apiService.getCatFact();

      if (!mounted) return;

      setState(() {
        _fact = result;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _error = 'Không thể tải dữ liệu. Vui lòng thử lại!';
        _isLoading = false;
      });
    }
  }

  // Đăng xuất và quay về màn hình Welcome
  void _logout() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const WelcomeScreen(),
      ),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Cat Fact',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _loadFact,
            icon: const Icon(Icons.refresh),
            tooltip: 'Tải lại dữ liệu',
          ),
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Đăng xuất',
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15),

              Text(
                'Xin chào, ${widget.userName}!',
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF29254D),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Hôm nay bạn sẽ khám phá điều gì về loài mèo?',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 35),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.pets_rounded,
                      size: 75,
                      color: Color(0xFF6C63FF),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      'DID YOU KNOW?',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6C63FF),
                        letterSpacing: 1.5,
                      ),
                    ),

                    const SizedBox(height: 25),

                    if (_isLoading)
                      const SizedBox(
                        height: 150,
                        child: LoadingWidget(),
                      )
                    else if (_error != null)
                      Column(
                        children: [
                          const Icon(
                            Icons.error_outline,
                            size: 45,
                            color: Colors.red,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _error!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 15),
                          ElevatedButton(
                            onPressed: _loadFact,
                            child: const Text('Thử lại'),
                          ),
                        ],
                      )
                    else
                      Text(
                        _fact,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 17,
                          height: 1.7,
                          color: Color(0xFF44415C),
                        ),
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: _isLoading ? null : _loadFact,
                  icon: const Icon(Icons.refresh),
                  label: const Text(
                    'KHÁM PHÁ SỰ THẬT MỚI',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
              ),

              const Spacer(),

              const Center(
                child: Text(
                  'Dữ liệu được cung cấp bởi CatFact API',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ),

              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
