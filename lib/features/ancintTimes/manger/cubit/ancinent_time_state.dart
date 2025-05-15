import 'package:egyptus/features/ancintTimes/data/model/ancient_time_model.dart';

abstract class AncinentTimeState {}

class AncinentTimeStateSuccess extends AncinentTimeState {
  List<AncientTimeModel> ancientTime;
  AncinentTimeStateSuccess({required this.ancientTime});
}

class AncinentTimeStateFailure extends AncinentTimeState {
  String errorMessege;
  AncinentTimeStateFailure({required this.errorMessege});
}

class AncinentTimeStateLoading extends AncinentTimeState {}

class AncinentTimeStateIntial extends AncinentTimeState {}
