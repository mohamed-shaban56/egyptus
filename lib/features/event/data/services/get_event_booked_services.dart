import 'package:egyptus/features/event/data/services/get_booked_event_api.dart';
import 'package:egyptus/features/event/data/model/get_event_booked_model.dart';

class GetBookedEventServices {
  Future<List<GetEventBookedModel>> getEvent({required String token}) async {
    Map<String, dynamic> jsonData = await GetBookedEventApi().getEvent(
        token: token,
        url: 'https://egyptos.runasp.net/api/BookingEventDate/BookedByUser');
    List<dynamic> eventDate = jsonData['eventDates'];
    List<GetEventBookedModel> events = [];
    for (var event in eventDate) {
      events.add(GetEventBookedModel.formjson(json: event));
    }

    return events;
  }
}
