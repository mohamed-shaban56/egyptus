import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/dashboard/presentation/widget/card_section2.dart';
import 'package:egyptus/features/dashboard/presentation/widget/card_seection1.dart';
import 'package:egyptus/features/guide/data/model/book_guide_model.dart';
// import 'package:egyptus/features/event/data/model/get_event_booked_model.dart';
// import 'package:egyptus/features/guide/data/model/book_guide_model.dart';
// import 'package:egyptus/features/transportaion/data/models/booked_transportation_model.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WhiteBackGroundChild extends StatelessWidget {
  WhiteBackGroundChild({super.key, required this.data, required this.id});
  final dynamic data;

  final int id;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: Container(
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(width: 1, color: Colors.black)),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CardSection1(
                    tempid: id,
                    Bookid: data.id,
                  ),
                  Divider(
                    endIndent: 20,
                    indent: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: data is BookGuideModel
                        ? Row(
                            children: [
                              Text(
                                data.firstname,
                                style: GoogleFonts.inter(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Constant.mainColor),
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text(
                                data.lastname,
                                style: GoogleFonts.inter(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: Constant.mainColor),
                              ),
                            ],
                          )
                        : Text(
                            clipName(name: data.name, length: data.name.length),
                            style: GoogleFonts.inter(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Constant.mainColor),
                          ),
                  ),
                  Divider(
                    endIndent: 20,
                    indent: 15,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: CardSection2(
                      price: data.price,
                      time: data.startDate,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  String clipName({required String name, required int length}) {
    String result = length >= 22 ? name.substring(0, 22) : name;
    return result;
  }
}
