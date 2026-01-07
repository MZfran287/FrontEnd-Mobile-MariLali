// class TripModel {
//   final String id;
//   final String title;
//   final String location;
//   final String image;
//   final double rating;
//   final int price;

//   TripModel({
//     required this.id,
//     required this.title,
//     required this.location,
//     required this.image,
//     required this.rating,
//     required this.price,
//   });

//   // factory TripModel.fromJson(Map<String, dynamic> json) {
//   //   return TripModel(
//   //     id: json['id'].toString(),
//   //     title: json['title'],
//   //     location: json['location'],
//   //     image: json['image'],
//   //     rating: double.parse(json['rating'].toString()),
//   //     price: json['price'],
//   //   );
//   }
// }


class Trip {
  final String id;
  final String title;
  final String image;
  final String location; 
  final String category;
  final String author;
  final int participants;
  final double rating;
  final int reviewCount;
  final String price;

  Trip({
    required this.id,
    required this.title,
    required this.image,
    required this.location,
    required this.category,
    required this.author,
    required this.participants,
    required this.rating,
    required this.reviewCount,
    required this.price,
  });
}
