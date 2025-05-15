import 'package:egyptus/features/musuim/data/musum_model.dart';
import 'package:egyptus/features/musuim/view/widget/musum_page_detail_info.dart';
import 'package:egyptus/features/musuim/view/widget/musum_page_details_button.dart';
import 'package:flutter/material.dart';

class MusumPageDetails extends StatelessWidget {
  const MusumPageDetails({super.key, required this.musumModel});
  final MusumModel musumModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff020032),
      body: Column(
        children: [
          Expanded(
              child: Container(
            decoration: BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(
                        'https://egyptos.runasp.net/${musumModel.image}')),
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24))),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Align(
                alignment: Alignment.topLeft,
                child: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                    )),
              ),
            ),
          )),
          Expanded(
              child: Container(
            color: Color(0xff020032),
            child: Padding(
              padding: const EdgeInsets.only(
                  top: 50, bottom: 20, left: 25, right: 25),
              child: Column(
                children: [
                  MusumPageDetailInfo(
                    musumModel: musumModel,
                  ),
                  Spacer(),
                  MusumPageDetailsButton()
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}
