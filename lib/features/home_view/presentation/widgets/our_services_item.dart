import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/guide/presention/view/guid_page.dart';
import 'package:egyptus/features/home_view/data/our_services_model.dart';
import 'package:egyptus/features/hotel/preserntation/view/hotel_page.dart';
import 'package:egyptus/features/transportaion/presentaion/view/splash_transportion_page.dart';
import 'package:flutter/material.dart';

class OurServicesItem extends StatelessWidget {
  const OurServicesItem(
      {super.key, required this.ourServicesModel, this.id = 0});
  final int id;
  final OurServicesModel ourServicesModel;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        switch (id) {
          case 0:
            Navigator.pushNamed(context, SplashTransportionPage.id);
            break;
          case 1:
            Navigator.pushNamed(context, HotelPage.id);
            break;
          case 2:
            Navigator.pushNamed(context, GuidPage.id);
            break;
        }
      },
      child: Card(
        elevation: 5,
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            textDirection: id == 1 ? TextDirection.rtl : TextDirection.ltr,
            children: [
              imageSection(ourServicesModel: ourServicesModel),
              SizedBox(
                width: 20,
              ),
              infoSection(ourServicesModel: ourServicesModel)
            ],
          ),
        ),
      ),
    );
  }
}

class imageSection extends StatelessWidget {
  const imageSection({
    super.key,
    required this.ourServicesModel,
  });

  final OurServicesModel ourServicesModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 114,
      width: 151,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover, image: AssetImage(ourServicesModel.image))),
    );
  }
}

class infoSection extends StatelessWidget {
  const infoSection({
    super.key,
    required this.ourServicesModel,
  });

  final OurServicesModel ourServicesModel;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            ourServicesModel.title,
            style:
                AppStyles.poppinsSemiBold24.copyWith(color: Color(0xff020032)),
          ),
          Text(
            ourServicesModel.desc,
            style: AppStyles.interRegular10
                .copyWith(color: Color(0xff2A475E), fontSize: 11),
          ),
        ],
      ),
    );
  }
}
