import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

class LocationService {
  Future<String> getCurrentAddress() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check whether location service is enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      return 'Location services are disabled';
    }

    // Check current permission status
    permission = await Geolocator.checkPermission();

    // Request permission if denied
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied) {
      return 'Location permission denied';
    }

    if (permission == LocationPermission.deniedForever) {
      return 'Location permission permanently denied';
    }

    // Fetch current latitude and longitude
    final Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    // Convert latitude and longitude into readable address
    final List<Placemark> placemarks = await placemarkFromCoordinates(
      position.latitude,
      position.longitude,
    );

    if (placemarks.isEmpty) {
      return 'Address not found';
    }

    final place = placemarks.first;

    return '${place.street}, ${place.locality}, ${place.administrativeArea}, ${place.country}';
  }
}