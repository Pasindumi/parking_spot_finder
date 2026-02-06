import 'package:flutter/material.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      color: Colors.grey[50],
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: () {}, icon: const Icon(Icons.facebook, color: Colors.blue)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.email, color: Colors.red)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.phone, color: Colors.green)),
            ],
          ),
          const SizedBox(height: 16),
          const Text('Contact Us: support@parkingfinder.com', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 8),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Terms & Conditions', style: TextStyle(color: Colors.indigo, fontSize: 12)),
              SizedBox(width: 20),
              Text('Privacy Policy', style: TextStyle(color: Colors.indigo, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 20),
          const Text('© 2024 Parking Spot Finder. All rights reserved.', style: TextStyle(color: Colors.grey, fontSize: 10)),
        ],
      ),
    );
  }
}
