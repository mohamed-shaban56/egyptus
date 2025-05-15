import 'dart:convert';

import 'package:http/http.dart' as http;

class GetBookedTransportApi {
  getBookedTransport({required String token, required String url}) async {
    Map<String, String> header = {'Authorization': 'Bearer $token'};

    http.Response response = await http.get(Uri.parse(url), headers: header);
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception(response.body);
    }
  }
}
