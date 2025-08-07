abstract class AddReviewState {}

class AddReviewSuccess extends AddReviewState {}

class AddReviewFailure extends AddReviewState {
  String error;
  AddReviewFailure({required this.error});
}

class AddReviewInitial extends AddReviewState {}
