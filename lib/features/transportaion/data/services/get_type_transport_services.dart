import 'dart:convert';

import 'package:egyptus/features/transportaion/data/services/type_transportation_model.dart';
import 'package:http/http.dart' as http;

class GetTypeTransportServices {
  Future<List<TypeTransportationModel>> getType({required int id}) async {
    http.Response response = await http.get(
        Uri.parse('https://egyptos.runasp.net/api/TransportTypes/Get/$id'));
    Map<String, dynamic> jsonData = jsonDecode(response.body);
    List<dynamic> privateTransports = jsonData['privateTransports'];
    List<TypeTransportationModel> typeTransport = [];
    for (var item in privateTransports) {
      typeTransport.add(TypeTransportationModel.fromjson(json: item));
    }
    return typeTransport;
  }
}
