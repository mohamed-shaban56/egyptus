import 'package:egyptus/features/event/data/model/event_model.dart';

abstract class EventState {}

class EventstateSucced extends EventState {
  List<EventModel> eventData;
  EventstateSucced({required this.eventData});
}

class EventstateLoading extends EventState {}

class EventstateFailure extends EventState {
  String error;
  EventstateFailure({required this.error});
}

class Eventstateinitial extends EventState {}
