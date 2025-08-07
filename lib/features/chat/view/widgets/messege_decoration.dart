import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/chat/data/chat_model.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class MessegeDecoration extends StatelessWidget {
  const MessegeDecoration({super.key, required this.chatModel});

  final ChatModel chatModel;
  @override
  Widget build(BuildContext context) {
    String formattedDate = DateFormat('hh:mm a').format(chatModel.time);
    return Padding(
      padding: EdgeInsets.only(
          bottom: 15,
          left: chatModel.isUser ? 40 : 0,
          right: chatModel.isUser ? 0 : 40),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
            color: chatModel.isUser ? Constant.mainColor : Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomLeft:
                  chatModel.isUser ? Radius.circular(20) : Radius.circular(0),
              bottomRight:
                  chatModel.isUser ? Radius.circular(0) : Radius.circular(20),
            )),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Column(
            children: [
              Text(
                chatModel.messege,
                style: AppStyles.poppinsRegular12.copyWith(
                    color: chatModel.isUser ? Colors.white : Constant.mainColor,
                    fontSize: 15),
              ),
              Row(
                children: [
                  Spacer(),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Text(
                      formattedDate,
                      style: AppStyles.interRegular10.copyWith(
                          color: chatModel.isUser
                              ? Colors.white
                              : Constant.mainColor),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
