import 'package:egyptus/features/guide/data/model/guide_model.dart';
import 'package:egyptus/features/guide/data/services/guide_api.dart';

class GuideServices {
  Future<List<GuideModel>> getGuideData() async {
    List<dynamic> jsonData = await GuideApi()
        .get(url: "https://egyptos.runasp.net/api/TourGuide/GetAll");
    List<GuideModel> GuideData = [];
    for (var item in jsonData) {
      GuideData.add(GuideModel.fromjson(jsonData: item));
    }
    return GuideData;
  }
}
