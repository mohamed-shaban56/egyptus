import 'package:egyptus/features/transportaion/data/services/book_trasnportation_services.dart';
import 'package:egyptus/features/transportaion/presentaion/manger/book_transportation_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookTransportationCubit extends Cubit<BookTransportationState> {
  BookTransportationCubit() : super(BookTransportationIntial());
  void sendDataToServices(
      {required String token, required Map<String, dynamic> bodyData}) async {
    emit(BookTransportationLoading());
    try {
      await BookTrasnportationServices()
          .sendDataToServer(bodyData: bodyData, token: token);
      emit(BookTransportationSuccess());
    } catch (e) {
      emit(BookTransportationFailure(error: e.toString()));
    }
  }
}
