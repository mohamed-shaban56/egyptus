import 'package:egyptus/core/utliz/constant.dart';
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
        backgroundColor: Constant.mainColor,
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
              )),

          backgroundColor: Constant.mainColor,
          actions: [
            IconButton(
                onPressed: () {
                  setState(() {
                    toggle = !toggle;
                  });
                },
                icon: Icon(
                  Icons.search,
                  size: 27,
                  color: Color(0xffD99A99),
                ))
          ],
          // leading: Image.asset(ImageAssets.musumeDrawer),
        ),
        body: MusumepageBody(
          togle: toggle,
        ),
      ),
    );
  }
}
