import 'dart:convert';

import 'package:http/http.dart' as http;

class BookGuidServices {
  Future<Map<String, dynamic>> sendDataToServer(
      {required Map<String, dynamic> data, required String token}) async {
    http.Response response = await http.post(
        Uri.parse(
            'https://egyptos.runasp.net/api/BookingTourGuide/BookATicket'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          "startBooking": data['startData'],
          "endBooking": data['endData'],
          "tourGuideId": data['id'],
        }));
    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(jsonDecode(response.body));
    }
  }
}
