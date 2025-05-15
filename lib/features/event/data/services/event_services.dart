import 'dart:developer';

import 'package:egyptus/features/event/data/services/api.dart';

import '../model/event_model.dart';

class EventServices {
  Future<List<EventModel>> getEventDat() async {
    List<dynamic> jsonData = await EventApi()
        .get(url: 'https://egyptos.runasp.net/api/Event/GetAll');

    List<EventModel> eventDataList = [];

    for (var item in jsonData) {
      eventDataList.add(EventModel.fromjson(jsonData: item));
    }
    if (eventDataList.isEmpty) {
      log('eventDataList is failur to send');
    }
    return eventDataList;
  }
}
