import 'package:egyptus/features/transportaion/data/models/transportation_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class DescriptionCategoryDetailsItem extends StatelessWidget {
  const DescriptionCategoryDetailsItem({
    super.key,
    required this.categotyData,
  });

  final TransportationModel categotyData;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          'Description:',
          style: GoogleFonts.inter(
              fontWeight: FontWeight.w600,
              fontSize: 14,
              color: Color(0xff616060),
              height: 3.2),
        ),
        TextButton(
          onPressed: () {
            Get.dialog(AlertDialog(
              backgroundColor: Color(0xff020032),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7)),
              content: Text(
                categotyData.desc,
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: Colors.white),
              ),
            ));
          },
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text("${categotyData.desc.substring(0, 17)}...more",
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    height: 1,
                    color: Colors.white)),
          ),
        ),
      ],
    );
  }
}
