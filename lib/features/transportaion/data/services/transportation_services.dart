import 'package:egyptus/features/transportaion/data/models/transportation_model.dart';
import 'package:egyptus/features/transportaion/data/services/trasnportation_api.dart';

class TransportationServices {
  Future<List<TransportationModel>> getAllTransportationData() async {
    List<dynamic> jsonData = await TrasnportationApi()
        .get(url: "https://egyptos.runasp.net/api/PrivateTransports/GetAll");
    List<TransportationModel> transportData = [];
    for (var item in jsonData) {
      transportData.add(TransportationModel.fromjson(jsonData: item));
    }
    return transportData;
  }
}
