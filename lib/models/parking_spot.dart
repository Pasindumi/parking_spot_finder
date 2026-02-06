import 'package:google_maps_flutter/google_maps_flutter.dart';

class ParkingSpot {
  final String id;
  final String name;
  final String address;
  final double pricePerHour;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final int availableSlots;
  final LatLng location;

  ParkingSpot({
    required this.id,
    required this.name,
    required this.address,
    required this.pricePerHour,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.availableSlots,
    required this.location,
  });
}
