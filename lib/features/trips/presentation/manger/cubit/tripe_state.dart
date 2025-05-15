import 'package:egyptus/features/trips/data/models/tripe_model.dart';

abstract class TripeState {}

class TripeStateSuccess extends TripeState {
  final List<TripeModel> tripInfo;
  TripeStateSuccess({required this.tripInfo});
}

class TripeStateFailure extends TripeState {
  final String error;
  TripeStateFailure({required this.error});
}

class TripeStateLoading extends TripeState {}

class TripeStateInitial extends TripeState {}
