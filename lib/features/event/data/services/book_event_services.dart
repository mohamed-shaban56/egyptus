import 'dart:convert';

import 'package:http/http.dart' as http;

class BookEventServices {
  Future<void> sendDataToServer(
      {required int id, required String token}) async {
    Map<String, String> header = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    final body = jsonEncode({});
    await http.post(
        Uri.parse(
            'https://egyptos.runasp.net/api/BookingEventDate/Booking/$id'),
        headers: header,
        body: body);
  }
}
