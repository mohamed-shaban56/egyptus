import 'package:egyptus/features/musuim/data/musum_model.dart';
import 'package:egyptus/features/musuim/data/musum_services.dart';
import 'package:egyptus/features/musuim/manger/cubit/musum_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MusumCubit extends Cubit<MusumState> {
  MusumCubit() : super(MusumStateInitial());
  void getMusumData([String? keyWord]) async {
    emit(MusumStateLoading());
    try {
      List<MusumModel> musum = await MusumServices().getMusumData();
      List<MusumModel> filterMusum = [];
      if (keyWord == null || keyWord.trim().isEmpty) {
        filterMusum = musum;
      } else {
        filterMusum = musum
            .where((item) =>
                item.name.toLowerCase().startsWith(keyWord.toLowerCase()))
            .toList();
      }

      emit(MusumStateSuccess(musum: filterMusum));
    } catch (e) {
      emit(MusumStateFulure(errorMessege: e.toString()));
    }
  }
}
