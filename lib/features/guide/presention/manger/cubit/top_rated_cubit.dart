import 'package:egyptus/features/guide/data/model/guide_model.dart';
import 'package:egyptus/features/guide/data/services/guide_services.dart';
import 'package:egyptus/features/guide/presention/manger/cubit/top_rated_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TopRatedCubit extends Cubit<TopRatedState> {
  TopRatedCubit() : super(TopRatedStateIntial());
  void getMaxRateGuideData() async {
    emit(TopRatedStateLoading());
    try {
      List<GuideModel> guideData = await GuideServices().getGuideData();
      List<GuideModel> filterRate = [];
      filterRate = guideData
          .where(
            (item) => item.rate > 3.0,
          )
          .toList();
      emit(TopRatedStateSuccess(guideData: filterRate));
    } catch (e) {
      emit(TopRatedStateFailure(errorMessege: e.toString()));
    }
  }
}
