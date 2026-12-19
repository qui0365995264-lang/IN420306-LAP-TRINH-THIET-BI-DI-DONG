
import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController =
  TextEditingController();

  String _keyword = '';

  final List<String> _items = [
    'Xe hơi',
    'Tàu hỏa',
    'Xe đạp',
    'Thông tin cá nhân',
    'Biểu mẫu người dùng',
  ];

  List<String> get _filteredItems {
    if (_keyword.trim().isEmpty) {
      return _items;
    }

    return _items
        .where(
          (item) => item.toLowerCase().contains(
        _keyword.trim().toLowerCase(),
      ),
    )
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search() {
    setState(() {
      _keyword = _searchController.text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'TÌM KIẾM',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.indigo,
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Nhập nội dung cần tìm...',
              prefixIcon: const Icon(Icons.search),
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _keyword = '';
                  });
                },
              ),
            ),
            onSubmitted: (_) => _search(),
          ),

          const SizedBox(height: 12),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _search,
              icon: const Icon(Icons.search),
              label: const Text('Tìm kiếm'),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            'Kết quả tìm kiếm:',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: _filteredItems.isEmpty
                ? const Center(
              child: Text('Không tìm thấy kết quả!'),
            )
                : ListView.builder(
              itemCount: _filteredItems.length,
              itemBuilder: (context, index) {
                return Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.search,
                      color: Colors.indigo,
                    ),
                    title: Text(_filteredItems[index]),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
