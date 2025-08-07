import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/home_view/presentation/views/our_services.dart';
import 'package:flutter/material.dart';

class OurServicesWidget extends StatelessWidget {
  const OurServicesWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, OurServices.id);
      },
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
            image: DecorationImage(
                fit: BoxFit.cover,
                alignment: Alignment.centerRight,
                image: AssetImage(ImageAssets.homeOurServices)),
            borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}
