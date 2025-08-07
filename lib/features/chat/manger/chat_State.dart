import 'package:egyptus/features/chat/data/chat_model.dart';

abstract class ChatState {}

class ChatStateSuccess extends ChatState {
  List<ChatModel> chat;
  ChatStateSuccess({required this.chat});
}

class ChatStateIntial extends ChatState {}

class ChatStateFailure extends ChatState {
  final String error;
  ChatStateFailure({required this.error});
}
