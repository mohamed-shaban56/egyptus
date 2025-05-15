class TypeTransportationModel {
  final num id;
  final String name;
  TypeTransportationModel({required this.id, required this.name});
  factory TypeTransportationModel.fromjson({required dynamic json}) {
    return TypeTransportationModel(id: json['id'], name: json['name']);
  }
}
