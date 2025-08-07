import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/clip_word_function.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/trips/data/models/tripe_model.dart';
import 'package:egyptus/features/trips/presentation/view/widgets/trip_add_review.dart';
import 'package:egyptus/features/trips/presentation/view/widgets/trip_details_review.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TripPageInfo extends StatelessWidget {
  const TripPageInfo({
    super.key,
    required this.tripeModel,
  });

  final TripeModel tripeModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                get3word(tripeModel.name, 4),
                style: GoogleFonts.inika(
                    fontSize: 17,
                    color: Constant.mainColor,
                    fontWeight: FontWeight.bold),
              ),
              Spacer(),
              Icon(
                Icons.star,
                color: Colors.amber,
              ),
              Text(
                '3,4',
                style:
                    GoogleFonts.inika(fontSize: 18, color: Constant.mainColor),
              ),
            ],
          ),
          ListTile(
            contentPadding: EdgeInsets.all(0),
            leading: Icon(
              Icons.calendar_month,
              color: Constant.mainColor,
            ),
            title: Text(
              tripeModel.date.substring(0, 10),
              style: AppStyles.poppinsMedum20
                  .copyWith(color: Constant.mainColor, fontSize: 17),
            ),
          ),
          // Container(
          //   height: 50,
          //   width: double.infinity,
          //   decoration: BoxDecoration(
          //       // color: Color(0xFFEEEEEE),
          //       borderRadius: BorderRadius.circular(10)),
          //   child: Row(
          //     mainAxisAlignment: MainAxisAlignment.start,
          //     children: [
          //       Text(
          //         'Price: ',
          //         style: AppStyles.poppinsMedum20
          //             .copyWith(color: Constant.mainColor, height: 2),
          //       ),
          //       Text(
          //         '${tripeModel.price}',
          //         style: AppStyles.poppinsMedum20
          //             .copyWith(color: Constant.mainColor, height: 2),
          //       ),
          //       SizedBox(
          //         width: 5,
          //       ),
          //     ],
          //   ),
          // ),
          SizedBox(
            height: 10,
          ),
          Text(
            tripeModel.desc.substring(0, 200),
            style:
                AppStyles.poppinsRegular14.copyWith(color: Constant.mainColor),
          ),
          SizedBox(
            height: 10,
          ),
          Text(
            'Reviews',
            style: GoogleFonts.inika(fontSize: 25, color: Constant.mainColor),
          ),
          SizedBox(
            height: 10,
          ),
          TripDetailsReview(),
          SizedBox(
            height: 25,
          ),
          Center(
            child: TripAddReview(
              id: tripeModel.id,
            ),
          ),
        ],
      ),
    );
  }
}
