import 'package:flutter/material.dart';
import '../models/parking_spot.dart';
import '../services/mock_data_service.dart';
import '../widgets/quick_search_widget.dart';
import '../widgets/filter_bar.dart';
import '../widgets/parking_spot_card.dart';
import '../widgets/app_footer.dart';
import 'map_view_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ParkingSpot> spots = MockDataService.getParkingSpots();

    return Scaffold(
      backgroundColor: Colors.grey[50], // Light background for contrast
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: Icon(Icons.local_parking, color: Colors.indigo),
          ),
        ),
        title: const Text(
          'SpotFinder', 
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white)
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications, color: Colors.white), 
            onPressed: () {}
          ),
          Padding(
             padding: const EdgeInsets.only(right: 16.0),
             child: CircleAvatar(
               backgroundColor: Colors.indigo[300],
               child: const Text('JD', style: TextStyle(color: Colors.white)),
             ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  hintText: 'Search location, date, or time...',
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14),
                ),
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 100,
                  decoration: const BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: QuickSearchWidget(),
                ),
              ],
            ),
            
            const SizedBox(height: 120), // Spacing for QuickSearchWidget overlap (approx)
            
            // Map Trigger
            GestureDetector(
              onTap: () {
                Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MapViewScreen()));
              },
              child: Container(
                 margin: const EdgeInsets.symmetric(horizontal: 20),
                 padding: const EdgeInsets.all(16),
                 decoration: BoxDecoration(
                   gradient: LinearGradient(colors: [Colors.blue.shade400, Colors.indigo.shade600]),
                   borderRadius: BorderRadius.circular(16),
                   boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(0,2))],
                 ),
                 child: const Row(
                   mainAxisAlignment: MainAxisAlignment.center,
                   children: [
                     Icon(Icons.map, color: Colors.white),
                     SizedBox(width: 10),
                     Text('View All Spots on Map', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                   ],
                 ),
              ),
            ),

            const SizedBox(height: 24),
            
            // Available Spots Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Available Spots', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black87)),
                  TextButton(onPressed: () {}, child: const Text('See All')),
                ],
              ),
            ),
            
            // Filter Bar
            const FilterBar(),
            const SizedBox(height: 10),

            // Spots List
            ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: spots.length,
              itemBuilder: (context, index) {
                return ParkingSpotCard(spot: spots[index]);
              },
            ),

            const SizedBox(height: 40),
            
            // Footer
            const AppFooter(),
          ],
        ),
      ),
    );
  }
}
