import 'package:egyptus/features/chat/data/chat_model.dart';
import 'package:egyptus/features/chat/manger/chat_State.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class ChatCubit extends Cubit<ChatState> {
  ChatCubit() : super(ChatStateIntial());
  String apiKey = 'AIzaSyAuXKBRAm_Y1McTxyJfDl5Mlip-hdG31OY';
  List<ChatModel> chat = [];
  Future<void> sendMessege({required String messege}) async {
    final model = GenerativeModel(model: 'gemini-1.5-flash', apiKey: apiKey);
    try {
      chat.add(ChatModel(messege: messege, isUser: true, time: DateTime.now()));
      emit(ChatStateSuccess(chat: chat));
      var content = [Content.text(messege)];
      var response = await model.generateContent(content);
      chat.add(ChatModel(
          messege: response.text ?? '', isUser: false, time: DateTime.now()));

      emit(ChatStateSuccess(chat: chat));
    } catch (e) {
      emit(ChatStateFailure(error: e.toString()));
    }
  }
}
