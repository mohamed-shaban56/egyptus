import 'package:egyptus/features/artificats/data/models/artificats_model.dart';
import 'package:egyptus/features/artificats/data/services/artificats_services.dart';
import 'package:egyptus/features/artificats/manger/artificats_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ArtificatsCubit extends Cubit<ArtificatsState> {
  ArtificatsCubit() : super(ArtificatsStateIntial());
  List<ArtificatsModel> artficatsData = [];
  void getFixedArtificatsData() async {
    emit(ArtificatsStateLoading());
    try {
      artficatsData = await ArtificatsServices().getFixedArtificatsData();
      emit(ArtificatsStateSuccess(artificatsData: artficatsData));
    } catch (e) {
      emit(ArtificatsStateFulure(errorMessege: e.toString()));
    }
  }

  void getSunkingArtificatsData() async {
    emit(ArtificatsStateLoading());
    try {
      List<ArtificatsModel> artficatsData =
          await ArtificatsServices().getSunkingArtificatsData();
      emit(ArtificatsStateSuccess(artificatsData: artficatsData));
    } catch (e) {
      emit(ArtificatsStateFulure(errorMessege: e.toString()));
    }
  }
}
