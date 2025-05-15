import 'package:egyptus/features/dashboard/manger/cubit/get_booked_data_state.dart';
import 'package:egyptus/features/event/data/model/get_event_booked_model.dart';
import 'package:egyptus/features/event/data/services/get_event_booked_services.dart';
import 'package:egyptus/features/guide/data/model/book_guide_model.dart';
import 'package:egyptus/features/guide/data/services/get_book_guid_services.dart';
import 'package:egyptus/features/transportaion/data/models/booked_transportation_model.dart';
import 'package:egyptus/features/transportaion/data/services/get_book_transport_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetBookedDataCubit extends Cubit<GetBookedDataState> {
  GetBookedDataCubit() : super(GetBookedDataInitial());

  void getGuide({required String token}) async {
    emit(GetBookedDataLoading());
    try {
      List<BookGuideModel> guide =
          await GetGuideBookedServices().getGuideFromServer(token: token);
      emit(GetBookedDataSuccess(data: guide));
    } catch (e) {
      emit(GetBookedDataFailure(error: e.toString()));
    }
  }

  void getTransport({required String token}) async {
    emit(GetBookedDataLoading());
    try {
      List<BookedTransportationModel> transport =
          await GetBookTransportServices().getTransportFromServer(token: token);
      emit(GetBookedDataSuccess(data: transport));
    } catch (e) {
      emit(GetBookedDataFailure(error: e.toString()));
    }
  }

  void getEvent({required String token}) async {
    emit(GetBookedDataLoading());
    try {
      List<GetEventBookedModel> event =
          await GetBookedEventServices().getEvent(token: token);
      emit(GetBookedDataSuccess(data: event));
    } catch (e) {
      emit(GetBookedDataFailure(error: e.toString()));
    }
  }
}
