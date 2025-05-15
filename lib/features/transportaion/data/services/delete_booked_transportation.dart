import 'package:http/http.dart' as http;

class DeleteBookedTransportation {
  Future<void> deleteTransportation(
      {required String token, required int id}) async {
    final headers = <String, String>{
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final body = r'';

    await http.put(
        Uri.parse(
            'https://egyptos.runasp.net/api/BookingPrivateTransports/CancelBooking/$id'),
        headers: headers,
        body: body);
  }
}
