import 'package:egyptus/features/transportaion/data/models/transportation_model.dart';
import 'package:egyptus/features/transportaion/presentaion/widgets/category_details_item_desc.dart';
import 'package:egyptus/features/transportaion/presentaion/widgets/description_category_details_price.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'build_decoration_method.dart';
import 'transportion_category_details_book_now.dart';
// import 'transportion_category_details_image.dart';
import 'transportion_category_details_info.dart';

class TransportionCategoryDetailsItem extends StatelessWidget {
  const TransportionCategoryDetailsItem(
      {super.key, required this.categotyData});
  final TransportationModel categotyData;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 200,
          width: 330,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                      'https://egyptos.runasp.net/${categotyData.transportImage}')),
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(7), topRight: Radius.circular(7))),
        ),
        Container(
          width: 330,
          decoration: buildBoxDecorationMethod(),
          child: Padding(
            padding: const EdgeInsets.only(top: 10, left: 10),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10, left: 3),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          clip2word(
                              categotyData.name, categotyData.name.length),
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontSize: 20,
                              color: Colors.white),
                        ),
                        Spacer(),
                        DescriptionCategoryDetailsPrice(
                            categotyData: categotyData),
                        SizedBox(
                          width: 10,
                        )
                      ],
                    ),
                    DescriptionCategoryDetailsItem(categotyData: categotyData),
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
                      width: 20,
                    ),
                    // Expanded(
                    //   child: TransportitionCategoryDetailsImage(
                    //     image: categotyData.transportImage,
                    //   ),
                    // ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

String clip2word(String text, int lenght) {
  var result = lenght > 12 ? text.substring(0, 13) : text;
  return result;
}
