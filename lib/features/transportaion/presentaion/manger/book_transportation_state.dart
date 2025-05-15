abstract class BookTransportationState {}

class BookTransportationSuccess extends BookTransportationState {}

class BookTransportationFailure extends BookTransportationState {
  String error;
  BookTransportationFailure({required this.error});
}

class BookTransportationLoading extends BookTransportationState {}

class BookTransportationIntial extends BookTransportationState {}
