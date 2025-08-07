import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/core/utliz/user_info.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatefulWidget {
  const HomeHeader({super.key, required this.scaffoldKey});
  final GlobalKey<ScaffoldState> scaffoldKey;

  @override
  State<HomeHeader> createState() => _HomeHeaderState();
}

class _HomeHeaderState extends State<HomeHeader> {
  Map<String, dynamic> userInfo = UserInfo.getUserInfo();
  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
            radius: 25, backgroundImage: AssetImage(ImageAssets.userImage)),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                'Hellow, ${userInfo['firstName']}',
                style: AppStyles.inikaRegular16
                    .copyWith(color: Constant.mainColor, fontSize: 14),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Text(
                'Welcome to Egyptos',
                style: AppStyles.inikaRegular16
                    .copyWith(color: Constant.mainColor, fontSize: 14),
              ),
            ),
          ],
        ),
        Spacer(),
        IconButton(
          onPressed: () {
            widget.scaffoldKey.currentState!.openDrawer();
          },
          icon: Icon(
            Icons.menu,
            size: 30,
          ),
        )
      ],
    );
  }
}
