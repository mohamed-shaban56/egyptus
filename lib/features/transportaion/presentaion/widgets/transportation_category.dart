import 'package:egyptus/features/transportaion/data/models/transport_category_model.dart';
import 'package:egyptus/features/transportaion/presentaion/widgets/book_now_transportation_category.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TransportationCategory extends StatelessWidget {
  const TransportationCategory(
      {super.key, required this.transportCategoryModel, required this.index});
  final TransportCategoryModel transportCategoryModel;
  final int index;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: Container(
        height: 93,
        width: 158,
        decoration: BoxDecoration(
          image: DecorationImage(
              alignment: Alignment.centerRight,
              image: AssetImage(transportCategoryModel.image)),
          color: transportCategoryModel.backgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Spacer(),
            Padding(
              padding: const EdgeInsets.only(left: 13),
              child: Text(
                transportCategoryModel.title,
                style: GoogleFonts.stickNoBills(
                    fontWeight: FontWeight.w500,
                    fontSize: 24,
                    color: Colors.white),
              ),
            ),
            SizedBox(
              height: 10,
            ),
            BookNowTransportationCategory(
              transportCategoryModel: transportCategoryModel,
              index: index,
            ),
          ],
        ),
      ),
    );
  }
}
