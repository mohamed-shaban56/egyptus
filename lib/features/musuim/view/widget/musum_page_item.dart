import 'package:egyptus/features/musuim/data/musum_model.dart';
import 'package:egyptus/features/musuim/view/musum_page_details.dart';
import 'package:egyptus/features/musuim/view/widget/museum_page_image.dart';
import 'package:egyptus/features/musuim/view/widget/musuem_page_info.dart';
import 'package:flutter/material.dart';

class MusumPageItem extends StatelessWidget {
  const MusumPageItem({super.key, required this.musumModel});
  final MusumModel musumModel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => MusumPageDetails(
                      musumModel: musumModel,
                    )));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          height: 130,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: Colors.white,
          ),
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              MuseumPageImage(
                image: musumModel.image,
              ),
              SizedBox(
                width: 15,
              ),
              MusuemPageInfo(
                musumModel: musumModel,
              )
            ]),
          ),
        ),
      ),
    );
  }
}
