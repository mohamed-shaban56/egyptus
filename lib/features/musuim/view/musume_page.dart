import 'package:egyptus/features/musuim/manger/cubit/musum_cubit.dart';
import 'package:egyptus/features/musuim/view/widget/musume_page_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MusumePage extends StatefulWidget {
  const MusumePage({super.key});
  static const id = 'MusumePage';

  @override
  State<MusumePage> createState() => _MusumePageState();
}

class _MusumePageState extends State<MusumePage> {
  bool toggle = false;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MusumCubit()..getMusumData(),
      child: Scaffold(
        backgroundColor: Color(0xFFEEEEEE),
        body: MusumepageBody(
          togle: toggle,
        ),
      ),
    );
  }
}
