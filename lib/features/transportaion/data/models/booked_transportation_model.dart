class BookedTransportationModel {
  final num id;
  final String name;
  final String startDate;
  final String endDate;
  final num price;
  BookedTransportationModel(
      {required this.name,
      required this.id,
      required this.endDate,
      required this.price,
      required this.startDate});
  factory BookedTransportationModel.formjson({required dynamic json}) {
    return BookedTransportationModel(
        id: json['id'],
        endDate: json['end'],
        price: json['totalPrice'],
        startDate: json['start'],
        name: json['privateTransport']['name']);
  }
}
