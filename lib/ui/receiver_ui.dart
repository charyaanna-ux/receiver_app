import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import '../provider/location_provider.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? _mapController;

  @override
  Widget build(BuildContext context) {
    final locationProvider = Provider.of<LocationProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Receiver App")),
      body:
          locationProvider.path.isNotEmpty
              ? GoogleMap(
                 myLocationEnabled: true,
                initialCameraPosition: const CameraPosition(
                  target: LatLng(0, 0),
                  zoom: 15,
                ),
                polylines: {
                  Polyline(
                    polylineId: const PolylineId("path"),
                    points: locationProvider.path,
                    color: Colors.blue,
                    width: 5,
                  ),
                },

                markers:

                         {
                          Marker(
                            markerId: const MarkerId("current"),
                            position: locationProvider.path.last,
                          ),
                        },


                onMapCreated: (controller) {
                  _mapController = controller;
                },
              )
              : Center(child: CircularProgressIndicator()),
    );
  }
}
