import 'package:flutter/material.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          _buildFilterChip('Closest', true),
          const SizedBox(width: 10),
          _buildFilterChip('Cheapest', false),
          const SizedBox(width: 10),
          _buildFilterChip('Rating 4.0+', false),
          const SizedBox(width: 10),
          _buildFilterChip('Secure', false),
           const SizedBox(width: 10),
          _buildFilterChip('EV Charging', false),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Chip(
      label: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.indigo[800],
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      backgroundColor: isSelected ? Colors.indigo : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: isSelected ? Colors.transparent : Colors.grey.shade300),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }
}
