import 'package:egyptus/features/trips/data/models/tripe_api.dart';
import 'package:egyptus/features/trips/data/models/tripe_model.dart';

class TripeServices {
  Future<List<TripeModel>> getTripeFromServer() async {
    Map<String, dynamic> jsonData = await TripeApi().get(
        url:
            'https://egyptus-node-production.up.railway.app/api/trips?page=1&limit=100');

    List<dynamic> collectionData = jsonData['data'];
    List<TripeModel> tripeInfo = [];
    for (var data in collectionData) {
      tripeInfo.add(TripeModel.fromJson(jsonData: data));
    }
    return tripeInfo;
  }
}
