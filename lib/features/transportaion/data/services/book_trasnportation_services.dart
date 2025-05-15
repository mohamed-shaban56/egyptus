import 'package:egyptus/features/transportaion/data/services/book_api.dart';

class BookTrasnportationServices {
  Future<void> sendDataToServer(
      {required String token, required Map<String, dynamic> bodyData}) async {
    await BookApi().postRequest(
        url: 'https://egyptos.runasp.net/api/BookingPrivateTransports/Create',
        token: token,
        bodyData: bodyData);
  }
}
