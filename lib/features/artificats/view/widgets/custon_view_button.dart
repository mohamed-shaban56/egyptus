import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/artificats/data/models/artificats_model.dart';
import 'package:egyptus/features/artificats/view/widgets/artificats_details.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class CustomViewButton extends StatelessWidget {
  const CustomViewButton({super.key, required this.artificatsModel});
  final ArtificatsModel artificatsModel;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => ArtificatsDetails(
                          artificatsModel: artificatsModel,
                        )));
          },
          child: Container(
            height: 30,
            width: 91,
            decoration: BoxDecoration(
                color: Color(0xff959580),
                borderRadius: BorderRadius.circular(4)),
            child: Center(
              child: Row(
                children: [
                  SizedBox(
                    width: 10,
                  ),
                  Text(
                    'View',
                    style: AppStyles.cairoBold20,
                  ),
                  Spacer(),
                  Image.asset(
                    ImageAssets.viewIcon,
                    color: Colors.white,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                ],
              ),
            ),
          ),
        ),
        Spacer(),
        Icon(
          FontAwesomeIcons.locationDot,
          color: Colors.white,
        )
      ],
    );
  }
}
