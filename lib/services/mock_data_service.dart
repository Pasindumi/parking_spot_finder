import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/parking_spot.dart';

class MockDataService {
  static List<ParkingSpot> getParkingSpots() {
    return [
      ParkingSpot(
        id: '1',
        name: 'Central Plaza Parking',
        address: '123 Main St, Downtown',
        pricePerHour: 5.0,
        rating: 4.8,
        reviewCount: 124,
        imageUrl: 'https://images.unsplash.com/photo-1506521781263-d8422e82f27a?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
        availableSlots: 12,
        location: const LatLng(37.7749, -122.4194),
      ),
      ParkingSpot(
        id: '2',
        name: 'Mall of City Garage',
        address: '456 Market Ave, Westside',
        pricePerHour: 3.5,
        rating: 4.2,
        reviewCount: 89,
        imageUrl: 'https://images.unsplash.com/photo-1470224114660-3f6686c562eb?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
        availableSlots: 45,
        location: const LatLng(37.7849, -122.4094),
      ),
      ParkingSpot(
        id: '3',
        name: 'Airport Long Term',
        address: '789 Airport Blvd',
        pricePerHour: 12.0,
        rating: 4.5,
        reviewCount: 310,
        imageUrl: 'https://images.unsplash.com/photo-1590674899484-d5640e854abe?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
        availableSlots: 8,
        location: const LatLng(37.6213, -122.3790),
      ),
      ParkingSpot(
        id: '4',
        name: 'Beachside Parking',
        address: '101 Ocean Dr',
        pricePerHour: 6.0,
        rating: 4.9,
        reviewCount: 56,
        imageUrl: 'https://images.unsplash.com/photo-1573348722427-f1d6d19baa17?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
        availableSlots: 0, 
        location: const LatLng(37.7600, -122.5000),
      ),
       ParkingSpot(
        id: '5',
        name: 'Downtown Secure Lot',
        address: '555 Pine St',
        pricePerHour: 8.0,
        rating: 4.6,
        reviewCount: 200,
        imageUrl: 'https://images.unsplash.com/photo-1546554746-173663b65a4c?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80',
        availableSlots: 15,
        location: const LatLng(37.7900, -122.4200),
      ),
    ];
  }
}
