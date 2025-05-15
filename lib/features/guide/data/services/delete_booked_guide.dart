import 'package:http/http.dart' as http;

class DeleteBookedGuid {
  Future<void> deleteGuide({required String token, required int id}) async {
    final headers = <String, String>{
      'Authorization': 'Bearer $token',
      'Content-Type': 'text/plain;charset=UTF-8',
    };

    await http.delete(
        Uri.parse('https://egyptos.runasp.net/api/BookingTourGuide/Delete/$id'),
        headers: headers);
  }
}
