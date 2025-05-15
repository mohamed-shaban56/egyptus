import 'package:egyptus/features/transportaion/data/models/booked_transportation_model.dart';
import 'package:egyptus/features/transportaion/data/services/get_booked_transport_api..dart';

class GetBookTransportServices {
  Future<List<BookedTransportationModel>> getTransportFromServer(
      {required String token}) async {
    List<dynamic> jsonData = await GetBookedTransportApi().getBookedTransport(
        token: token,
        url:
            'https://egyptos.runasp.net/api/BookingPrivateTransports/GetAllForUser');

    List<BookedTransportationModel> transports = [];
    for (var transport in jsonData) {
      transports.add(BookedTransportationModel.formjson(json: transport));
    }

    return transports;
  }
}
