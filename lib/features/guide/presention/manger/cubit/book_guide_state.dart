abstract class BookGuideState {}

class BookGuideStateSuccess extends BookGuideState {
  final Map<String, dynamic> response;
  BookGuideStateSuccess({required this.response});
}

class BookGuideStateLoading extends BookGuideState {}

class BookGuideStateFailure extends BookGuideState {
  String error;
  BookGuideStateFailure({required this.error});
}

class BookGuideStateInitial extends BookGuideState {}
