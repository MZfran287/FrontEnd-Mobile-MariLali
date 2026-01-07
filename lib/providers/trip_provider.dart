// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import '../models/trip_model.dart';

// class TripProvider extends ChangeNotifier {
//   List<TripModel> trips = [];
//   bool isLoading = false;

//   Future<void> fetchTrips() async {
//     isLoading = true;
//     notifyListeners();

//     // dummy dulu, backend tinggal ganti endpoint
//     final response = await http.get(
//       Uri.parse('https://mocki.io/v1/0a47cfc7-9f5c-4fd0-a1fd-87c14a74e5a2'),
//     );

//     if (response.statusCode == 200) {
//       final List data = jsonDecode(response.body);
//       trips = data.map((e) => TripModel.fromJson(e)).toList();
//     }

//     isLoading = false;
//     notifyListeners();
//   }
// }


import 'package:flutter/material.dart';
import '../models/trip_model.dart';
import '../data/dummy_trips.dart';

class TripProvider extends ChangeNotifier {
  bool isLoading = false;
  List<Trip> trips = [];

  void loadDummyTrips() async {
    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 800));
    trips = dummyTrips;

    isLoading = false;
    notifyListeners();
  }
}
