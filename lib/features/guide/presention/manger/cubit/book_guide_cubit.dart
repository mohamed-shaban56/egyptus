import 'package:egyptus/features/guide/data/services/book_guid_services.dart';
import 'package:egyptus/features/guide/presention/manger/cubit/book_guide_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BookGuideCubit extends Cubit<BookGuideState> {
  BookGuideCubit() : super(BookGuideStateInitial());
  sendbookGuid(
      {required Map<String, dynamic> data, required String token}) async {
    emit(BookGuideStateLoading());
    try {
      Map<String, dynamic> response =
          await BookGuidServices().sendDataToServer(data: data, token: token);
      emit(BookGuideStateSuccess(response: response));
    } catch (e) {
      emit(BookGuideStateFailure(error: e.toString()));
    }
  }
}
