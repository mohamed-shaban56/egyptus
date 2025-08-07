import 'package:egyptus/features/musuim/view/widget/custom_text_fild.dart';
import 'package:flutter/material.dart';

class MuseumPageBackgroundInfo extends StatelessWidget {
  const MuseumPageBackgroundInfo({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(20),
          child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.white,
              )),
        ),
        Positioned(bottom: 40, left: 0, right: 0, child: CustomTextFild()),
        Positioned(
          bottom: -10,
          left: 0,
          right: 0,
          child: Container(
            height: 35,
            width: double.infinity,
            decoration: BoxDecoration(
                color: Color(0xFFEEEEEE),
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20))),
          ),
        )
      ],
    );
  }
}
