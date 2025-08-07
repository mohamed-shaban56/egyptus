import 'dart:convert';

import 'package:http/http.dart' as http;

class Api {
  Future<Map<String, dynamic>> post({
    required String url,
    required Map<String, dynamic> data,
  }) async {
    String formattedData = data.entries
        .map((e) =>
            "${Uri.encodeComponent(e.key)}=${Uri.encodeComponent(e.value.toString())}")
        .join("&");

    http.Response response = await http.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/x-www-form-urlencoded'},
      body: formattedData,
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return {'message': response.body};
    } else {
      try {
        final error = jsonDecode(response.body);
        throw Exception(error['errors']);
      } catch (e) {
        throw Exception('Error ${response.statusCode}: ${response.body}');
      }
    }
  }

  Future<Map<String, dynamic>> loginRequst(
      {required String url, required Map<String, dynamic> data}) async {
    http.Response response =
        await http.post(Uri.parse(url), body: jsonEncode(data), headers: {
      'Content-Type': 'application/json',
    });
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('error ${response.statusCode} ${response.body}');
    }
  }
}
