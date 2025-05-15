import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/transportaion/presentaion/view/transportation_page.dart';
import 'package:flutter/material.dart';

class SplashTransportionPage extends StatelessWidget {
  const SplashTransportionPage({super.key});
  static const id = 'SplashTransportionPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: Colors.black,
                  size: 27,
                )),
            SizedBox(
              height: 20,
            ),
            Container(
              height: 620,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.cover, image: AssetImage(ImageAssets.car))),
            ),
            Text(
              'Empowering Your Travel Experience with Us',
              style: AppStyles.poppinsBold24,
            ),
            SizedBox(
              height: 10,
            ),
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, TransportationPage.id);
              },
              child: Container(
                height: 42,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Constant.mainColor,
                    borderRadius: BorderRadius.circular(38)),
                child: Center(
                  child: Text(
                    "Let's go",
                    style: AppStyles.poppinsSemiBold14
                        .copyWith(color: Colors.white),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
