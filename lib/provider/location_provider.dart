import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationProvider extends ChangeNotifier {
  final List<LatLng> _path = [];
  // LatLng? _currentLatLng;
  // LatLng? get currentLatLng => _currentLatLng;
  List<LatLng> get path => _path;

  LocationProvider() {
    _listenToLocationUpdates();
    // _getCurrentLocation();
  }

  void _listenToLocationUpdates() {
    FirebaseFirestore.instance
        .collection("locations")
        .orderBy("timestamp", descending: false)
        .snapshots()
        .listen((snapshot) {
      _path.clear();
      for (var doc in snapshot.docs) {
        final data = doc.data();
        final lat = data["latitude"];
        final lng = data["longitude"];
        _path.add(LatLng(lat, lng));
        print('paath hai$path');
      }
      notifyListeners();
    });
  }
  // Future<void> _getCurrentLocation() async {
  //   // Ask for location permissions
  //   LocationPermission permission = await Geolocator.requestPermission();
  //   if (permission == LocationPermission.denied ||
  //       permission == LocationPermission.deniedForever) {
  //     return;
  //   }
  //
  //   final position = await Geolocator.getCurrentPosition(
  //
  //     locationSettings: LocationSettings(
  //       accuracy: LocationAccuracy.high
  //     ),
  //   );
  //     _currentLatLng = LatLng(position.latitude, position.longitude);
  //       print('current location $_currentLatLng');
  //      notifyListeners();
  // }

}
