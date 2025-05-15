class HotelModel {
  final String name;
  final String locationName;
  final String adress;
  final num rate;
  final num price;
  final String faceBook;
  final String phone;
  final String wbsite;
  final String image;
  final num late;
  final num long;
  HotelModel(
      {required this.locationName,
      required this.faceBook,
      required this.phone,
      required this.name,
      required this.image,
      required this.adress,
      required this.price,
      required this.long,
      required this.late,
      required this.rate,
      required this.wbsite});
  factory HotelModel.fromJson({required dynamic jsonData}) {
    return HotelModel(
        locationName: jsonData['locationName'],
        faceBook: jsonData['facebook'],
        phone: jsonData['phoneNumber'],
        name: jsonData['name'],
        price: jsonData['pricePerHour'],
        rate: jsonData['rate'],
        wbsite: jsonData['webSite'],
        adress: jsonData['address'],
        image: jsonData["imageUrl"],
        long: jsonData['longitude'],
        late: jsonData['latitude']);
  }
}
