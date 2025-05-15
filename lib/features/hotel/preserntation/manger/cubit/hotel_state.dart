import 'package:egyptus/features/hotel/data/model/hotel_model.dart';

abstract class HotelState {}

class HotelStateSuccess extends HotelState {
  List<HotelModel> hotelData;
  HotelStateSuccess({required this.hotelData});
}

class HotelStateLoading extends HotelState {}

class HotelStateFailure extends HotelState {
  String errorMessege;
  HotelStateFailure({required this.errorMessege});
}

class HotelStateInitial extends HotelState {}
