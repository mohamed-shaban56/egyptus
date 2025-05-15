import 'package:egyptus/features/guide/data/model/guide_model.dart';

abstract class TopRatedState {}

class TopRatedStateSuccess extends TopRatedState {
  List<GuideModel> guideData;
  TopRatedStateSuccess({required this.guideData});
}

class TopRatedStateLoading extends TopRatedState {}

class TopRatedStateIntial extends TopRatedState {}

class TopRatedStateFailure extends TopRatedState {
  String errorMessege;
  TopRatedStateFailure({required this.errorMessege});
}
