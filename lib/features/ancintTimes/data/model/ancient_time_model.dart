class AncientTimeModel {
  final String title;
  final String desc;
  final String timeOfMangement;
  final String image;
  AncientTimeModel(
      {required this.title,
      required this.timeOfMangement,
      required this.desc,
      required this.image});
  factory AncientTimeModel.fromJson(dynamic jsonData) {
    return AncientTimeModel(
        title: jsonData['title'],
        timeOfMangement: jsonData['date'],
        desc: jsonData['description'],
        image: jsonData['imageUrl']);
  }
}
