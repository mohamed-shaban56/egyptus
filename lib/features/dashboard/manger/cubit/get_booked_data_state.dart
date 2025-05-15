abstract class GetBookedDataState {}

class GetBookedDataSuccess extends GetBookedDataState {
  List<dynamic> data;
  GetBookedDataSuccess({required this.data});
}

class GetBookedDataFailure extends GetBookedDataState {
  final String error;
  GetBookedDataFailure({required this.error});
}

class GetBookedDataLoading extends GetBookedDataState {}

class GetBookedDataInitial extends GetBookedDataState {}
