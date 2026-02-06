import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../models/parking_spot.dart';
import '../services/mock_data_service.dart';
import '../widgets/parking_spot_card.dart';

class MapViewScreen extends StatefulWidget {
  const MapViewScreen({super.key});

  @override
  State<MapViewScreen> createState() => _MapViewScreenState();
}

class _MapViewScreenState extends State<MapViewScreen> {
  late GoogleMapController mapController;
  final LatLng _center = const LatLng(37.7749, -122.4194);
  final Set<Marker> _markers = {};
  ParkingSpot? _selectedSpot;

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
    _loadMarkers();
  }

  void _loadMarkers() {
    final spots = MockDataService.getParkingSpots();
    setState(() {
      _markers.clear();
      for (var spot in spots) {
        _markers.add(
          Marker(
            markerId: MarkerId(spot.id),
            position: spot.location,
            infoWindow: InfoWindow(
              title: spot.name,
              snippet: '\$${spot.pricePerHour}/hr',
            ),
            onTap: () {
              setState(() {
                _selectedSpot = spot;
              });
            },
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nearby Parking Spots'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.indigo,
        elevation: 0,
      ),
      body: Stack(
        children: [
          GoogleMap(
            onMapCreated: _onMapCreated,
            initialCameraPosition: CameraPosition(
              target: _center,
              zoom: 13.0,
            ),
            markers: _markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: true,
          ),
          if (_selectedSpot != null)
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: GestureDetector(
                onTap: () {
                  // Navigate to details or book
                },
                child: Container(
                  // Use a close button or similar to dismiss? 
                  // For now, just a card wrapper
                  child: Stack(
                    children: [
                      ParkingSpotCard(spot: _selectedSpot!),
                      Positioned(
                        top: 5,
                        right: 5,
                        child: CircleAvatar(
                          backgroundColor: Colors.black45,
                          radius: 12,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: const Icon(Icons.close, size: 16, color: Colors.white),
                            onPressed: () {
                              setState(() {
                                _selectedSpot = null;
                              });
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
