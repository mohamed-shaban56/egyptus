import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/chat/manger/chat_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChatingTextFild extends StatefulWidget {
  ChatingTextFild({super.key});

  @override
  State<ChatingTextFild> createState() => _ChatingTextFildState();
}

class _ChatingTextFildState extends State<ChatingTextFild> {
  final TextEditingController controller = TextEditingController();
  @override
  void dispose() {
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        hintText: 'Type your messege',
        filled: true,
        fillColor: Colors.white,
        suffixIcon: IconButton(
            onPressed: () {
              BlocProvider.of<ChatCubit>(context)
                  .sendMessege(messege: controller.text);
              controller.clear();
            },
            icon: Icon(
              Icons.send,
              color: Constant.mainColor,
            )),
        enabledBorder: buildOutLineINputBorder(),
        focusedBorder: buildOutLineINputBorder(),
        border: buildOutLineINputBorder(),
      ),
    );
  }

  OutlineInputBorder buildOutLineINputBorder() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: Colors.white),
      borderRadius: BorderRadius.circular(16),
    );
  }
}
