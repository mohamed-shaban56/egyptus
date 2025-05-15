class GetEventBookedModel {
  final num id;
  final String name;
  final String startDate;
  final String endDate;
  final num price;
  GetEventBookedModel(
      {required this.name,
      required this.id,
      required this.endDate,
      required this.price,
      required this.startDate});
  factory GetEventBookedModel.formjson({required dynamic json}) {
    return GetEventBookedModel(
        name: json['event']['name'],
        id: json['id'],
        endDate: json['endDate'],
        price: json['price'],
        startDate: json['startDate']);
  }
}
