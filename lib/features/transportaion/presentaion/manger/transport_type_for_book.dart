import 'package:egyptus/features/transportaion/data/services/get_type_transport_services.dart';
import 'package:egyptus/features/transportaion/data/services/type_transportation_model.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/transport_type__for_book_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TransportTypeForBookCubit extends Cubit<TransportTypeForBookState> {
  TransportTypeForBookCubit() : super(TransportTypeForBookInitial());
  void getApproprateList({required String category}) async {
    if (category == 'Car') {
      List<TypeTransportationModel> type =
          await GetTypeTransportServices().getType(id: 1);

      emit(TransportTypeForBookSuccess(data: type));
    } else if (category == 'Scoter') {
      List<TypeTransportationModel> type =
          await GetTypeTransportServices().getType(id: 3);

      emit(TransportTypeForBookSuccess(data: type));
    } else {
      List<TypeTransportationModel> type =
          await GetTypeTransportServices().getType(id: 4);

      emit(TransportTypeForBookSuccess(data: type));
    }
  }
}
