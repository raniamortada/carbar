import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:dio/dio.dart';

class MapScreen extends StatefulWidget {
  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _controller;
  Set<Marker> _markers = {};
  List<dynamic> _shops = [];

  @override
  void initState() {
    super.initState();
    _fetchShops();
  }

  // Fetch shops from API
  void _fetchShops() async {
    try {
      var response = await Dio().get('https://your-api-endpoint.com/shops');
      setState(() {
        _shops = response.data;
        _markers = _shops.map((shop) {
          return Marker(
            markerId: MarkerId(shop['id'].toString()),
            position: LatLng(shop['latitude'], shop['longitude']),
            infoWindow: InfoWindow(
              title: shop['name'],
              snippet: shop['shop_type'],
            ),
            onTap: () {
              _onMarkerTapped(shop);
            },
            icon: BitmapDescriptor.defaultMarkerWithHue(_getMarkerColor(shop['shop_type'])),
          );
        }).toSet();
      });
    } catch (e) {
      print('Error fetching shops: $e');
    }
  }

  // Define marker color based on shop type
  double _getMarkerColor(String shopType) {
    switch (shopType) {
      case 'Car washing':
        return BitmapDescriptor.hueBlue;
      case 'Car maintenance':
        return BitmapDescriptor.hueCyan;
      case 'Charging point':
        return BitmapDescriptor.hueOrange;
      default:
        return BitmapDescriptor.hueRed;
    }
  }

  // When marker is tapped, navigate to the shop details page
  void _onMarkerTapped(dynamic shop) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ShopDetailsScreen(shop: shop),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height*0.7,
      width: double.infinity,
      child: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: LatLng(-6.595038, 106.806039), // Initial position of map
          zoom: 14,
        ),
        markers: _markers,
        onMapCreated: (GoogleMapController controller) {
          _controller = controller;
        },
      ),
    );
  }
}

// Shop details screen
class ShopDetailsScreen extends StatelessWidget {
  final dynamic shop;

  ShopDetailsScreen({required this.shop});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(shop['name']),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Shop Type: ${shop['shop_type']}',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 8),
            Text(
              'Latitude: ${shop['latitude']}',
              style: TextStyle(fontSize: 16),
            ),
            Text(
              'Longitude: ${shop['longitude']}',
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            // Add more details as necessary
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Navigate back to the map
              },
              child: Text('Back to Map'),
            ),
          ],
        ),
      ),
    );
  }
}
