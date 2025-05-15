import 'package:egyptus/features/transportaion/data/models/transportation_model.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

class TransportationCategorydetailsInfo extends StatelessWidget {
  const TransportationCategorydetailsInfo(
      {super.key, required this.transportitionCategoryinfo});
  final TransportationModel transportitionCategoryinfo;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Capacity:  ',
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Color(0xff616060),
                  height: 3.2),
            ),
            Text(
              "${transportitionCategoryinfo.capacity}",
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: Colors.white),
            ),
          ],
        ),
        Row(
          children: [
            Text(
              'Quantity:  ',
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                  color: Color(0xff616060),
                  height: 3.2),
            ),
            Text(
              "${transportitionCategoryinfo.quantity}",
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                  color: Colors.white),
            ),
          ],
        ),
        transportitionCategoryinfo.isAvailable
            ? Text(
                "Available",
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                    color: Colors.white,
                    height: 2),
              )
            : Text(
                "NotAvilable",
                style: GoogleFonts.inter(
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                    color: Colors.white,
                    height: 2),
              ),
        Row(
          children: [
            Text(
              r"$",
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
            Text(
              " ${transportitionCategoryinfo.price}",
              style: GoogleFonts.inter(
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: Colors.white,
                  height: 2),
            ),
          ],
        ),
        SizedBox(
          height: 40,
        )
      ],
    );
  }
}
