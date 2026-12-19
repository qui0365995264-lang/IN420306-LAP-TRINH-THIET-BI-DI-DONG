
import 'package:flutter/material.dart';

class TransportTabs extends StatelessWidget {
  const TransportTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const TabBar(
            labelColor: Colors.indigo,
            unselectedLabelColor: Colors.grey,
            indicatorColor: Colors.indigo,
            tabs: [
              Tab(
                icon: Icon(Icons.directions_car),
                text: 'Xe hơi',
              ),
              Tab(
                icon: Icon(Icons.train),
                text: 'Tàu hỏa',
              ),
              Tab(
                icon: Icon(Icons.directions_bike),
                text: 'Xe đạp',
              ),
            ],
          ),

          SizedBox(
            height: 180,
            child: TabBarView(
              children: [
                _buildTransportItem(
                  Icons.directions_car,
                  'Phương tiện xe hơi',
                  Colors.blue,
                ),
                _buildTransportItem(
                  Icons.train,
                  'Phương tiện tàu hỏa',
                  Colors.orange,
                ),
                _buildTransportItem(
                  Icons.directions_bike,
                  'Phương tiện xe đạp',
                  Colors.green,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransportItem(
      IconData icon,
      String title,
      Color color,
      ) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 85,
            color: color,
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
