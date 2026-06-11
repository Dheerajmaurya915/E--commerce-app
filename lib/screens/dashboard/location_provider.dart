import 'package:flutter/material.dart';

import '../../service/location_service.dart';

class LocationProvider extends ChangeNotifier {
  final LocationService _locationService = LocationService();

  bool _isLoading = false;
  String _address = 'Location not fetched yet';

  bool get isLoading => _isLoading;
  String get address => _address;

  Future<void> fetchCurrentAddress() async {
    _isLoading = true;
    notifyListeners();

    try {
      _address = await _locationService.getCurrentAddress();
    } catch (e) {
      _address = 'Failed to fetch location';
    }

    _isLoading = false;
    notifyListeners();
  }
}