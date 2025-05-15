import 'package:egyptus/features/event/data/cubit/event_state.dart';
import 'package:egyptus/features/event/data/model/event_model.dart';
import 'package:egyptus/features/event/data/services/event_services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EventCubit extends Cubit<EventState> {
  EventCubit() : super(Eventstateinitial());
  void getEventData([String? keyWord]) async {
    emit(EventstateLoading());
    try {
      List<EventModel> filterData = [];
      List<EventModel> events = await EventServices().getEventDat();
      if (keyWord == null || keyWord.isEmpty) {
        filterData = events;
      } else {
        filterData = events
            .where((e) =>
                e.name.isNotEmpty &&
                e.name.toLowerCase().startsWith(keyWord.toLowerCase()))
            .toList();
      }
      emit(EventstateSucced(eventData: filterData));
    } catch (e) {
      emit(EventstateFailure(error: e.toString()));
    }
  }
}
