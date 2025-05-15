class ArtificatsModel {
  final String name;
  final String image;
  final String image1;
  final String image2;
  final String image3;
  final String image4;
  final WorkingData day1;
  final WorkingData day2;
  final WorkingData day3;
  final WorkingData day4;
  final WorkingData day5;
  final WorkingData day6;
  final WorkingData day7;
  final String desc;
  final num lat;
  final num long;
  ArtificatsModel(
      {required this.name,
      required this.image,
      required this.image1,
      required this.image2,
      required this.image3,
      required this.image4,
      required this.desc,
      required this.lat,
      required this.long,
      required this.day1,
      required this.day2,
      required this.day3,
      required this.day4,
      required this.day5,
      required this.day6,
      required this.day7});
  factory ArtificatsModel.fromJson({required dynamic jsonData}) {
    List<dynamic> workinglength = jsonData['working'];

    return ArtificatsModel(
      name: jsonData['name'],
      image: jsonData['imageUrl'],
      image1: jsonData['areaImages'][0]['imageUrl'],
      image2: jsonData['areaImages'][1]['imageUrl'],
      image3: jsonData['areaImages'][2]['imageUrl'],
      image4: jsonData['areaImages'][3]['imageUrl'],
      desc: jsonData['description'],
      lat: jsonData['latitude'],
      long: jsonData['longitude'],
      day1: workinglength.length > 0
          ? WorkingData.fromJson(jsonData: jsonData['working'][0])
          : temp,
      day2: workinglength.length > 1
          ? WorkingData.fromJson(jsonData: jsonData['working'][1])
          : temp,
      day3: workinglength.length > 2
          ? WorkingData.fromJson(jsonData: jsonData['working'][2])
          : temp,
      day4: workinglength.length > 3
          ? WorkingData.fromJson(jsonData: jsonData['working'][3])
          : temp,
      day5: workinglength.length > 4
          ? WorkingData.fromJson(jsonData: jsonData['working'][4])
          : temp,
      day6: workinglength.length > 5
          ? WorkingData.fromJson(jsonData: jsonData['working'][5])
          : temp,
      day7: workinglength.length > 6
          ? WorkingData.fromJson(jsonData: jsonData['working'][6])
          : temp,
    );
  }
}

class WorkingData {
  final String day;
  final String startDate;
  final String endDate;
  WorkingData(
      {required this.day, required this.endDate, required this.startDate});
  factory WorkingData.fromJson({required dynamic jsonData}) {
    return WorkingData(
        day: jsonData['day'],
        endDate: jsonData['endTime'],
        startDate: jsonData['startTime']);
  }
}

var temp = WorkingData(day: 'N/a', endDate: '00:00', startDate: '00:00');
