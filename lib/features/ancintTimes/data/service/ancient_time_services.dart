import 'package:egyptus/features/ancintTimes/data/model/ancient_time_model.dart';
import 'package:egyptus/features/ancintTimes/data/service/ancinent_time_api.dart';

class AncientTimeServices {
  getAncinetTimeData() async {
    List<dynamic> jsonData = await AncinentTimeApi()
        .get(url: "https://egyptos.runasp.net/api/Historical/GetAll");
    List<AncientTimeModel> ancinetTimeData = [];
    for (var item in jsonData) {
      ancinetTimeData.add(AncientTimeModel.fromJson(item));
    }
    return ancinetTimeData;
  }
}
