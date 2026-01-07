import '../models/location_model.dart';

final List<LocationModel> dummyLocations = [
  LocationModel(
    id: 1,
    name: 'Tirta Empul',
    image: 'assets/images/location_1.jpg',
    category: 'Culture, Spiritual',
    priceMin: 100000,
    priceMax: 1000000,
    rating: 4.5,
    description: 'Tempat pemandian suci di Bali.',
  ),
  LocationModel(
    id: 2,
    name: 'Nusa Penida',
    image: 'assets/images/location_2.jpg',
    category: 'Nature, Adventure',
    priceMin: 200000,
    priceMax: 1500000,
    rating: 4.8,
    description: 'Pulau eksotis dengan pemandangan laut.',
  ),
];
