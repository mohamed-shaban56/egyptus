import 'package:egyptus/features/auth_feature/data/api.dart';

class Services {
  Future<Map<String, dynamic>> singnUp(
      {required Map<String, dynamic> data}) async {
    Map<String, dynamic> jsonData = await Api().post(
      url: 'https://egyptos.runasp.net/api/Auth/Register',
      data: data,
    );

    return jsonData;
  }

  Future<Map<String, dynamic>> login(
      {required Map<String, dynamic> data}) async {
    Map<String, dynamic> jsonData = await Api().loginRequst(
        url: 'https://egyptos.runasp.net/api/Auth/Login', data: data);
    return jsonData;
  }
}
