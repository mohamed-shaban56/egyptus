import 'package:http/http.dart' as http;

class AddReviewApi {
  Future<void> addReview(
      {required String url,
      required Map<String, String> body,
      required Map<String, String> header}) async {
    await http.post(Uri.parse(url), body: body, headers: header);
  }
}
