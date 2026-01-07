class LocationModel {
  final int id;
  final String name;
  final String image;
  final String category;
  final int priceMin;
  final int priceMax;
  final double rating;
  final String description;

  LocationModel({
    required this.id,
    required this.name,
    required this.image,
    required this.category,
    required this.priceMin,
    required this.priceMax,
    required this.rating,
    required this.description,
  });
}
