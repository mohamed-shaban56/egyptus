import 'package:egyptus/features/ancintTimes/data/model/ancient_time_model.dart';
import 'package:egyptus/features/ancintTimes/data/service/ancient_time_services.dart';
import 'package:egyptus/features/ancintTimes/manger/cubit/ancinent_time_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AncinentTimeCubit extends Cubit<AncinentTimeState> {
  AncinentTimeCubit() : super(AncinentTimeStateIntial());

  getAncinentTimeData() async {
    emit(AncinentTimeStateLoading());
    try {
      List<AncientTimeModel> data =
          await AncientTimeServices().getAncinetTimeData();
      emit(AncinentTimeStateSuccess(ancientTime: data));
    } catch (e) {
      emit(AncinentTimeStateFailure(errorMessege: e.toString()));
    }
  }
}
