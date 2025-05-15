import 'package:egyptus/features/transportaion/data/models/transportation_model.dart';
import 'package:egyptus/features/transportaion/presentaion/widgets/category_details_item_desc.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'build_decoration_method.dart';
import 'transportion_category_details_book_now.dart';
import 'transportion_category_details_image.dart';
import 'transportion_category_details_info.dart';

class TransportionCategoryDetailsItem extends StatelessWidget {
  const TransportionCategoryDetailsItem(
      {super.key, required this.categotyData});
  final TransportationModel categotyData;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 330,
        decoration: buildBoxDecorationMethod(),
        child: Padding(
          padding: const EdgeInsets.only(top: 10, left: 10, bottom: 10),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10, left: 3),
            child: Column(
              children: [
                Text(
                  categotyData.name,
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 23,
                      color: Colors.white),
                ),
                DescriptionCategoryDetailsItem(categotyData: categotyData),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    SizedBox(
                      width: 152,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TransportationCategorydetailsInfo(
                            transportitionCategoryinfo: categotyData,
                          ),
                          TransportitionCategoryDetailsBookNow(
                            id: categotyData.id,
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: TransportitionCategoryDetailsImage(
                        image: categotyData.transportImage,
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
