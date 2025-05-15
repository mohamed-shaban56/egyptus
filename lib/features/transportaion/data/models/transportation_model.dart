class TransportationModel {
  final String name;
  final String transportImage;
  final String type;
  final num price;
  final num capacity;
  final num quantity;
  final num id;
  final bool isAvailable;
  final String desc;
  TransportationModel(
      {required this.name,
      required this.type,
      required this.price,
      required this.desc,
      required this.id,
      required this.isAvailable,
      required this.capacity,
      required this.quantity,
      required this.transportImage});
  factory TransportationModel.fromjson({required dynamic jsonData}) {
    return TransportationModel(
        name: jsonData['name'],
        type: jsonData['transportType']['name'],
        price: jsonData['pricePerHour'],
        desc: jsonData['description'],
        isAvailable: jsonData['isAvailable'],
        capacity: jsonData['capacity'],
        quantity: jsonData['quantity'],
        transportImage: jsonData['imageUrl'],
        id: jsonData['id']);
  }
}
