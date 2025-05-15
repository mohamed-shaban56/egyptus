import 'package:egyptus/features/artificats/data/models/artificats_model.dart';
import 'package:egyptus/features/artificats/data/services/artificats_api.dart';

class ArtificatsServices {
  Future<List<ArtificatsModel>> getFixedArtificatsData() async {
    Map<String, dynamic> jsonData = await ArtificatsApi()
        .get(url: "https://egyptos.runasp.net/api/AreaTypes/Get/1");
    List<dynamic> area = jsonData['areas'];
    List<ArtificatsModel> fixedartificatsData = [];
    for (var item in area) {
      fixedartificatsData.add(ArtificatsModel.fromJson(jsonData: item));
    }

    return fixedartificatsData;
  }

  Future<List<ArtificatsModel>> getSunkingArtificatsData() async {
    Map<String, dynamic> jsonData = await ArtificatsApi()
        .get(url: "https://egyptos.runasp.net/api/AreaTypes/Get/3");
    List<dynamic> area = jsonData['areas'];
    List<ArtificatsModel> sunkingArtificatsData = [];
    for (var item in area) {
      sunkingArtificatsData.add(ArtificatsModel.fromJson(jsonData: item));
    }
    return sunkingArtificatsData;
  }
}
