class BookGuideModel {
  final num id;
  final String name;
  final String startDate;
  final String endDate;
  final num price;
  BookGuideModel(
      {required this.name,
      required this.id,
      required this.endDate,
      required this.price,
      required this.startDate});
  factory BookGuideModel.formjson({required dynamic json}) {
    return BookGuideModel(
      id: json['id'],
      endDate: json['endBooking'],
      price: json['totalPrice'],
      startDate: json['startBooking'],
      name: json['tourGuideFirstName'],
    );
  }
}
