import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/data/models/about_us_model.dart';
import 'package:egyptus/features/hotel/preserntation/view/hotel_page.dart';
import 'package:egyptus/features/musuim/view/musume_page.dart';
import 'package:egyptus/features/transportaion/presentaion/view/transportation_page.dart';
import 'package:egyptus/features/trips/presentation/view/trips_page.dart';
import 'package:flutter/material.dart';

class AboutUsListviewItem extends StatelessWidget {
  const AboutUsListviewItem({
    super.key,
    required this.aboutUsModel,
  });
  final AboutUsModel aboutUsModel;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 136,
      width: 146,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover, image: AssetImage(aboutUsModel.image))),
      child: Column(
        children: [
          Spacer(),
          Container(
            height: 40,
            width: 130,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(3),
                color: Color(0xffEBD778)),
            child: Center(
              child: TextButton(
                onPressed: () {
                  if (aboutUsModel.name == 'Hotel') {
                    Navigator.pushNamed(context, HotelPage.id);
                  } else if (aboutUsModel.name == 'Transportation') {
                    Navigator.pushNamed(context, TransportationPage.id);
                  } else if (aboutUsModel.name == 'Musume') {
                    Navigator.pushNamed(context, MusumePage.id);
                  } else if (aboutUsModel.name == 'Trip') {
                    Navigator.pushNamed(context, TripsPage.id);
                  }
                },
                child: Text(
                  aboutUsModel.name,
                  style: AppStyles.cairoBold20
                      .copyWith(fontSize: 16, color: Color(0xff020032)),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 20,
          )
        ],
      ),
    );
  }
}
