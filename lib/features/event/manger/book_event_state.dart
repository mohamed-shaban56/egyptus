abstract class BookEventState {}

class BookEventStateSuccess extends BookEventState {}

class BookEventStateFauilure extends BookEventState {
  String error;
  BookEventStateFauilure({required this.error});
}

class BookEventStateLoading extends BookEventState {}

class BookEventStateInitial extends BookEventState {}
