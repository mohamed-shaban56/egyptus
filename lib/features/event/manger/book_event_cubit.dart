import 'package:egyptus/features/event/data/services/book_event_services.dart';
import 'package:egyptus/features/event/manger/book_event_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookEventCubit extends Cubit<BookEventState> {
  BookEventCubit() : super(BookEventStateInitial());
  void sentDatatoService({required int id, required String token}) async {
    emit(BookEventStateLoading());
    try {
      await BookEventServices().sendDataToServer(id: id, token: token);
      emit(BookEventStateSuccess());
    } catch (e) {
      emit(BookEventStateFauilure(error: e.toString()));
    }
  }
}
