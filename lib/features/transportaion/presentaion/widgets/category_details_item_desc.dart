import 'package:egyptus/features/transportaion/data/models/transportation_model.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

class DescriptionCategoryDetailsItem extends StatelessWidget {
  const DescriptionCategoryDetailsItem({
    super.key,
    required this.categotyData,
  });

  final TransportationModel categotyData;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Description:  ',
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Colors.white,
                  height: 3.2),
            ),

            Text(clip3word(categotyData.desc, true),
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    height: 1,
                    color: Color(0xff949494))),

            // TextButton(
            //   onPressed: () {
            //     Get.dialog(AlertDialog(
            //       backgroundColor: Color(0xff020032),
            //       shape: RoundedRectangleBorder(
            //           borderRadius: BorderRadius.circular(7)),
            //       content: Text(
            //         categotyData.desc,
            //         style: GoogleFonts.inter(
            //             fontWeight: FontWeight.w600,
            //             fontSize: 14,
            //             color: Colors.white),
            //       ),
            //     ));
            //   },
            //   child: FittedBox(
            //     fit: BoxFit.scaleDown,
            //     child: Text("${categotyData.desc.substring(0, 17)}...more",
            //         style: GoogleFonts.inter(
            //             fontWeight: FontWeight.w600,
            //             fontSize: 13,
            //             height: 1,
            //             color: Colors.white)),
            //   ),
            // ),
          ],
        ),
        Text(clip3word(categotyData.desc, false),
            style: GoogleFonts.inter(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                height: 1,
                color: Color(0xff949494))),
      ],
    );
  }

  String clip3word(String text, bool firstThreeWord) {
    List<String> word = text.trim().split(RegExp(r'\s+'));
    if (word.length <= 3) {
      return text;
    } else if (firstThreeWord == true) {
      return word.sublist(0, 2).join(' ');
    }
    return word.sublist(3).join(' ');
  }
}
