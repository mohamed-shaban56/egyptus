// import 'package:intl/intl.dart';

import 'dart:developer';

class EventModel {
  final String location;
  final String name;
  final String date;
  final String image;
  final String insideImage;
  final num price;
  final num id;
  final String desc;
  EventModel(
      {required this.desc,
      required this.name,
      required this.date,
      required this.image,
      required this.id,
      required this.insideImage,
      required this.location,
      required this.price});
  factory EventModel.fromjson({required dynamic jsonData}) {
    var eventDatas = jsonData['eventDates'][0];
    // DateTime dateTime = DateTime.parse(eventDatas['startDate']);
    // String date = DateFormat('dd/MM/yyyy').format(dateTime);

    log("$eventDatas");
    return EventModel(
        date: eventDatas['startDate'],
        image: eventDatas['eventImages'][0]['imageUrl'],
        insideImage: eventDatas['eventImages'][1]['imageUrl'],
        location: eventDatas['location'],
        price: eventDatas['price'],
        desc: jsonData['description'],
        name: jsonData['name'],
        id: jsonData['id']);
  }
}
