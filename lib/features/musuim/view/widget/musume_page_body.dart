import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/musuim/view/widget/custom_text_fild.dart';
import 'package:egyptus/features/musuim/view/widget/musume_page_listView.dart';
import 'package:flutter/material.dart';

class MusumepageBody extends StatelessWidget {
  const MusumepageBody({super.key, required this.togle});
  final bool togle;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        togle ? CustomTextFild() : SizedBox.shrink(),
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            'Museums',
            style:
                AppStyles.poppinsSemiBold24.copyWith(color: Color(0xffD99A99)),
          ),
        ),
        SizedBox(
          height: 30,
        ),
        MusumePageListView()
      ],
    );
  }
}
