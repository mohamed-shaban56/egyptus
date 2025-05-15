import 'package:egyptus/features/guide/data/model/guide_model.dart';

abstract class GuideState {}

class GuideStateSuccess extends GuideState {
  List<GuideModel> guideData;
  GuideStateSuccess({required this.guideData});
}

class GuideStateLoading extends GuideState {}

class GuideStateIntial extends GuideState {}

class GuideStateFailure extends GuideState {
  String errorMessege;
  GuideStateFailure({required this.errorMessege});
}
