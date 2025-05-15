import 'package:egyptus/features/transportaion/data/models/transportation_model.dart';

abstract class TrasnportationState {}

class TransportationStateSuccess extends TrasnportationState {
  final List<TransportationModel> transportData;
  TransportationStateSuccess({required this.transportData});
}

class TransportationStateFailure extends TrasnportationState {
  final String errorMessege;
  TransportationStateFailure({required this.errorMessege});
}

class TransportationStateLoading extends TrasnportationState {}

class TransportationStateIntial extends TrasnportationState {}
