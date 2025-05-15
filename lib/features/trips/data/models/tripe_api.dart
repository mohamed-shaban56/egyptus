import 'dart:convert';

import 'package:http/http.dart' as http;

class TripeApi {
  Future<Map<String, dynamic>> get({required String url}) async {
    http.Response response = await http.get(Uri.parse(url));

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('there was an error in fetch tripe data');
    }
  }
}
