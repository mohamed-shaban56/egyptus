import 'package:egyptus/features/musuim/data/musum_model.dart';
import 'package:egyptus/features/musuim/view/widget/musum_page_detail_info.dart';
import 'package:flutter/material.dart';

class MusumPageDetails extends StatelessWidget {
  const MusumPageDetails({super.key, required this.musumModel});
  final MusumModel musumModel;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFEEEEEE),
      body: Column(
        children: [
          Expanded(
              child: Container(
            decoration: BoxDecoration(
                color: Colors.red,
                image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage(
                        'https://egyptos.runasp.net/${musumModel.image}')),
                borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24))),
            child: Stack(
              children: [
                Padding(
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
                            bottomLeft: Radius.circular(20))),
                  ),
                )
              ],
            ),
          )),
          Expanded(
              child: Container(
            color: Color(0xFFEEEEEE),
            child: Padding(
              padding: const EdgeInsets.only(
                  top: 50, bottom: 20, left: 25, right: 25),
              child: Column(
                children: [
                  MusumPageDetailInfo(
                    musumModel: musumModel,
                  ),
                  // Spacer(),
                  // MusumPageDetailsButton()
                ],
              ),
            ),
          )),
        ],
      ),
    );
  }
}
