import 'package:egyptus/features/guide/data/model/book_guide_model.dart';
import 'package:egyptus/features/guide/data/services/get_guide_book_api.dart';

class GetGuideBookedServices {
  Future<List<BookGuideModel>> getGuideFromServer(
      {required String token}) async {
    List<dynamic> jsonData = await GetBookedGuideApi().getBookedGuide(
        token: token,
        url: 'https://egyptos.runasp.net/api/BookingTourGuide/BookedByUser');

    List<BookGuideModel> guides = [];
    for (var guide in jsonData) {
      guides.add(BookGuideModel.formjson(json: guide));
    }

    return guides;
  }
}
