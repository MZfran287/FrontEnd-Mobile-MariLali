import 'package:flutter/material.dart';
import '../models/location_model.dart';
import '../data/dummy_location.dart'; // ← PATH INI PENTING

class LocationProvider extends ChangeNotifier {
  bool isLoading = true;
  List<LocationModel> locations = [];

  void loadDummyLocations() {
    isLoading = true;
    notifyListeners();

    Future.delayed(const Duration(seconds: 1), () {
      locations = dummyLocations;
      isLoading = false;
      notifyListeners();
    });
  }
}
