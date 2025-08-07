class BookGuideModel {
  final num id;
  final String firstname;
  final String lastname;
  final String startDate;
  final String endDate;
  final num price;
  BookGuideModel(
      {required this.firstname,
      required this.id,
      required this.lastname,
      required this.endDate,
      required this.price,
      required this.startDate});
  factory BookGuideModel.formjson({required dynamic json}) {
    return BookGuideModel(
      id: json['id'],
      endDate: json['endBooking'],
      price: json['totalPrice'],
      startDate: json['startBooking'],
      firstname: json['tourGuideFirstName'],
      lastname: json['tourGuideLastName'],
    );
  }
}
