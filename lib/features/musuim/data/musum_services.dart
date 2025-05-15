import 'package:egyptus/features/musuim/data/musum_api.dart';
import 'package:egyptus/features/musuim/data/musum_model.dart';

class MusumServices {
  Future<List<MusumModel>> getMusumData() async {
    Map<String, dynamic> jsonData = await MusumApi()
        .get(url: 'https://egyptos.runasp.net/api/AreaTypes/Get/8');

    List<dynamic> musums = jsonData['areas'];
    List<MusumModel> musumData = [];
    for (var item in musums) {
      musumData.add(MusumModel.fromJson(jsonData: item));
    }
    return musumData;
  }
}
