import 'dart:developer';

import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/chat/manger/chat_State.dart';
import 'package:egyptus/features/chat/manger/chat_cubit.dart';
import 'package:egyptus/features/chat/view/widgets/chating_text_fild.dart';
import 'package:egyptus/features/chat/view/widgets/messege_decoration.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatBootView extends StatelessWidget {
  const ChatBootView({super.key});
  static const id = 'chatboot';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEEEE),
      appBar: AppBar(
          backgroundColor: Color(0xFFEEEEEE),
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back)),
          centerTitle: true,
          title: Text('Chat with Egyptus',
              style: AppStyles.poppinsSemiBold16
                  .copyWith(fontSize: 20, color: Constant.mainColor))),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: Expanded(
          child: Column(
            children: [
              BlocBuilder<ChatCubit, ChatState>(
                builder: (context, state) {
                  if (state is ChatStateFailure) {
                    log('chat error ${state.error}');
                  } else if (state is ChatStateSuccess) {
                    return Expanded(
                      flex: 18,
                      child: ListView.builder(
                          itemCount: state.chat.length,
                          itemBuilder: (context, index) => MessegeDecoration(
                                chatModel: state.chat[index],
                              )),
                    );
                  }
                  return Text('');
                },
              ),
              Spacer(),
              ChatingTextFild()
            ],
          ),
        ),
      ),
    );
  }
}
