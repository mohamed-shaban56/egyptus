import 'package:egyptus/features/transportaion/data/services/type_transportation_model.dart';

abstract class TransportTypeForBookState {}

class TransportTypeForBookSuccess extends TransportTypeForBookState {
  List<TypeTransportationModel> data;
  TransportTypeForBookSuccess({required this.data});
}

class TransportTypeForBookInitial extends TransportTypeForBookState {}
