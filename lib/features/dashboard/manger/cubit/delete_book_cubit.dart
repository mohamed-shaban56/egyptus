import 'package:egyptus/features/dashboard/manger/cubit/delete_book_state.dart';
import 'package:egyptus/features/event/data/services/delete_booked_event_services.dart';
import 'package:egyptus/features/guide/data/services/delete_booked_guide.dart';
import 'package:egyptus/features/transportaion/data/services/delete_booked_transportation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DeleteBookCubit extends Cubit<DeleteBookState> {
  DeleteBookCubit() : super(DeleteBookInitial());
  Future<void> deleteEvent({required int id, required String token}) async {
    await DeleteBookedEventServices().deleteEvent(id: id, token: token);
    emit(DeleteBookSuccess());
  }

  Future<void> deleteGuide({required int id, required String token}) async {
    await DeleteBookedGuid().deleteGuide(id: id, token: token);
    emit(DeleteBookSuccess());
  }

  Future<void> deleteTransportation(
      {required String token, required int id}) async {
    await DeleteBookedTransportation()
        .deleteTransportation(token: token, id: id);
    emit(DeleteBookSuccess());
  }
}
