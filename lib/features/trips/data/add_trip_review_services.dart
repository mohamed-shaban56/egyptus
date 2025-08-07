import 'package:egyptus/features/trips/data/models/add_review_api.dart';

class AddTripReviewServices {
  Future<void> sendReviewToServer(
      {required String comment,
      required String rate,
      required String tripId}) async {
    Map<String, String> header = {
      'Authorization':
          'Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiI1ZjZmOGZlMy05OTAyLTQ5ZTctYmZlYi1mNWJkMmJlZDc3MmUiLCJlbWFpbCI6ImFobWVkZXp6NDNhQGdtYWlsLmNvbSIsImdpdmVuX25hbWUiOiJtb2hhbWVkIiwiZmFtaWx5X25hbWUiOiJzaGFiYW4iLCJqdGkiOiIwMTk3MjFhNi00NDQyLTc5NzktODU4Ny01MmMzZWU3OWE0NDIiLCJyb2xlcyI6WyJVc2VyIl0sImV4cCI6MTc4MDE1MjIzNCwiaXNzIjoiaHR0cDovL2xvY2FsaG9zdDo1MTcwIiwiYXVkIjoiaHR0cDovL2xvY2FsaG9zdDo1MTcwIn0.cPhr5sjPpl_54vdV-OEHR0krAYiTQRwEOeWLHQPTpSw',
      'Content-Type': 'application/x-www-form-urlencoded',
    };
    Map<String, String> body = {
      'Comment': comment,
      'Rate': rate,
      'TripId': tripId
    };
    await AddReviewApi().addReview(
        url: 'https://egyptos.runasp.net/api/TripReviews/Add',
        body: body,
        header: header);
  }
}
