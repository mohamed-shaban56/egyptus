import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:egyptus/features/hotel/data/services/hotel_api.dart';

class HotelServices {
  Future<List<HotelModel>> getHotelData() async {
    List<dynamic> jsonData = await HotelApi()
        .get(url: 'https://egyptos.runasp.net/api/Hotels/GetAll');
    List<HotelModel> hotelData = [];
    for (var item in jsonData) {
      hotelData.add(HotelModel.fromJson(jsonData: item));
    }
    return hotelData;
  }
}
