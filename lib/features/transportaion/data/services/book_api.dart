import 'dart:convert';

import 'package:http/http.dart' as http;

class BookApi {
  postRequest(
      {required String url,
      required String token,
      required Map<String, dynamic> bodyData}) async {
    Map<String, String> header = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };
    Map<String, dynamic> body = {
      "start": bodyData['start'],
      "end": bodyData['end'],
      "location": bodyData['location'],
      "privateTransportId": bodyData['privateTransportId']
    };
    http.Response response = await http.post(
      Uri.parse(url),
      headers: header,
      body: jsonEncode(body),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      jsonDecode(response.body);
    } else {
      throw Exception(response.body);
    }
  }
}
