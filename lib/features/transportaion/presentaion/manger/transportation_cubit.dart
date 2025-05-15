import 'package:egyptus/features/transportaion/data/models/transportation_model.dart';
import 'package:egyptus/features/transportaion/data/services/transportation_services.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/trasnportation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TransportationCubit extends Cubit<TrasnportationState> {
  TransportationCubit() : super(TransportationStateIntial());

  void getAllData() async {
    emit(TransportationStateLoading());
    try {
      List<TransportationModel> transportationData =
          await TransportationServices().getAllTransportationData();

      emit(TransportationStateSuccess(transportData: transportationData));
    } catch (e) {
      emit(TransportationStateFailure(errorMessege: e.toString()));
    }
  }
}
