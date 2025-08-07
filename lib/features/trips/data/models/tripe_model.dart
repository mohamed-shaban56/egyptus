class TripeModel {
  final String imgeauarl;
  final String name;
  final String adress;
  final num price;
  final String tripeType;
  final String date;
  final String desc;
  final num id;
  TripeModel(
      {required this.adress,
      required this.date,
      required this.desc,
      required this.imgeauarl,
      required this.id,
      required this.name,
      required this.price,
      required this.tripeType});

  factory TripeModel.fromJson({required dynamic jsonData}) {
    var area = jsonData['Areas'];
    return TripeModel(
        adress: area['Address'],
        date: jsonData['DepartureTime'],
        desc: area['Description'],
        imgeauarl: area['ImageUrl'],
        name: area['Name'],
        price: jsonData['Price'],
        tripeType: area['AreaTypes']['Name'],
        id: jsonData['Id']);
  }
}
