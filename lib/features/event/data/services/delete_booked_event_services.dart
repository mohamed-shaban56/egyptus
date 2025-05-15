import 'package:http/http.dart' as http;

class DeleteBookedEventServices {
  Future<void> deleteEvent({required String token, required int id}) async {
    final headers = <String, String>{
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final body = r'';

    await http.delete(
        Uri.parse('https://egyptos.runasp.net/api/BookingEventDate/Delete/$id'),
        headers: headers,
        body: body);
  }
}
