import 'package:egyptus/features/guide/data/model/guide_model.dart';
import 'package:egyptus/features/guide/data/services/guide_services.dart';
import 'package:egyptus/features/guide/presention/manger/cubit/guide_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GuideCubit extends Cubit<GuideState> {
  GuideCubit() : super(GuideStateIntial());
  void getAllGuideData() async {
    emit(GuideStateLoading());
    try {
      List<GuideModel> guideData = await GuideServices().getGuideData();
      emit(GuideStateSuccess(guideData: guideData));
    } catch (e) {
      emit(GuideStateFailure(errorMessege: e.toString()));
    }
  }

  void getMaxPriceGuideData() async {
    emit(GuideStateLoading());
    try {
      List<GuideModel> guideData = await GuideServices().getGuideData();
      List<GuideModel> filterPrice = [];
      filterPrice = guideData
          .where(
            (item) => item.pricePerHour > 700,
          )
          .toList();
      emit(GuideStateSuccess(guideData: filterPrice));
    } catch (e) {
      emit(GuideStateFailure(errorMessege: e.toString()));
    }
  }

  void getMaxExperinceGuideData() async {
    emit(GuideStateLoading());
    try {
      List<GuideModel> guideData = await GuideServices().getGuideData();
      List<GuideModel> filterExpertice = [];
      filterExpertice = guideData
          .where(
            (item) => item.experience > 3,
          )
          .toList();
      emit(GuideStateSuccess(guideData: filterExpertice));
    } catch (e) {
      emit(GuideStateFailure(errorMessege: e.toString()));
    }
  }

  void getMaxRateGuideData() async {
    emit(GuideStateLoading());
    try {
      List<GuideModel> guideData = await GuideServices().getGuideData();
      List<GuideModel> filterRate = [];
      filterRate = guideData
          .where(
            (item) => item.rate > 3.0,
          )
          .toList();
      emit(GuideStateSuccess(guideData: filterRate));
    } catch (e) {
      emit(GuideStateFailure(errorMessege: e.toString()));
    }
  }
}
