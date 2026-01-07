import 'package:flutter/material.dart';
import '../models/itinerary_model.dart';
import '../data/dummy_itinerary.dart';

class ItineraryProvider extends ChangeNotifier {
  List<ItineraryDay> itinerary = [];

  void loadDummyItinerary() {
    itinerary = dummyItinerary;
    notifyListeners();
  }
}
