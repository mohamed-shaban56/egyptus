class MusumModel {
  final String name;
  final String image;
  final String location;
  final String description;
  final double lat;
  final double long;
  MusumModel(
      {required this.name,
      required this.image,
      required this.lat,
      required this.long,
      required this.description,
      required this.location});
  factory MusumModel.fromJson({required dynamic jsonData}) {
    return MusumModel(
        name: jsonData['name'],
        image: jsonData["imageUrl"],
        description: jsonData['description'],
        location: jsonData["address"],
        lat: jsonData['latitude'],
        long: jsonData['longitude']);
  }
}
