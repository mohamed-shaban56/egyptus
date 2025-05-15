import 'package:egyptus/features/trips/data/models/tripe_model.dart';
import 'package:egyptus/features/trips/data/tripe_services.dart';
import 'package:egyptus/features/trips/presentation/manger/cubit/tripe_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripeCubit extends Cubit<TripeState> {
  TripeCubit() : super(TripeStateInitial());

  Future<void> getTripe({required String categoryName}) async {
    emit(TripeStateLoading());
    try {
      List<TripeModel> tripeInfo = await TripeServices().getTripeFromServer();
      List<TripeModel> filterTrip = [];
      filterTrip = tripeInfo
          .where((element) => element.tripeType == categoryName)
          .toList();
      // log('tripeInfo length${tripeInfo.length}');
      emit(TripeStateSuccess(tripInfo: filterTrip));
    } catch (e) {
      emit(TripeStateFailure(error: e.toString()));
    }
  }
}
