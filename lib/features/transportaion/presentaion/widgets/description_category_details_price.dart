import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/transportaion/data/models/transportation_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DescriptionCategoryDetailsPrice extends StatelessWidget {
  const DescriptionCategoryDetailsPrice({
    super.key,
    required this.categotyData,
  });

  final TransportationModel categotyData;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 27,
      width: 63,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              r"$",
              style: TextStyle(color: Constant.mainColor, fontSize: 16),
            ),
            Text(
              " ${categotyData.price}",
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  fontSize: 16,
                  color: Constant.mainColor),
            ),
          ],
        ),
      ),
    );
  }
}
