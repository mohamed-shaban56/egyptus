import 'dart:developer';

import 'package:egyptus/features/trips/data/add_trip_review_services.dart';
import 'package:egyptus/features/trips/presentation/manger/cubit/add_review_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddReviewCubit extends Cubit<AddReviewState> {
  AddReviewCubit() : super(AddReviewInitial());

  Future<void> addReviewFunction(
      {required String comment,
      required String rate,
      required String tripId}) async {
    try {
      await AddTripReviewServices()
          .sendReviewToServer(comment: comment, rate: rate, tripId: tripId);
      log('sucess comment for trip');
      emit(AddReviewSuccess());
    } catch (e) {
      log('faild to add commet--------->$e');
      emit(AddReviewFailure(error: e.toString()));
    }
  }
}
