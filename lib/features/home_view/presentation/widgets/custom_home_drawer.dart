import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/about_us/view/about_us.dart';
import 'package:egyptus/features/home_view/presentation/views/home_view.dart';
import 'package:flutter/material.dart';

class CustomHomeDrawer extends StatelessWidget {
  const CustomHomeDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DrawerHeader(
            padding: EdgeInsets.all(0),
            child: Container(
              height: 300,
              width: double.infinity,
              color: Constant.mainColor,
              child: Padding(
                padding: const EdgeInsets.only(top: 90),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 55,
                      child: Image.asset(
                        ImageAssets.userImage,
                      ),
                    ),
                    Column(
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Text(
                          'Mohamed Shaban',
                          style: AppStyles.poppinsRegular14
                              .copyWith(color: Colors.white),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 20),
                          child: Text(
                            'mohamed@gmail.com',
                            style: AppStyles.poppinsRegular14
                                .copyWith(color: Colors.white, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            )),
        Padding(
          padding: const EdgeInsets.only(top: 30),
          child: GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, HomeView.id);
            },
            child: ListTile(
              leading: Icon(Icons.home),
              title: Text('Home'),
            ),
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, AboutUs.id);
          },
          child: ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('About Us'),
          ),
        ),
        Spacer(),
        ListTile(
          leading: Icon(Icons.settings),
          title: Text('Settings'),
        ),
        ListTile(
          leading: Icon(Icons.logout),
          title: Text('Log Out'),
        )
      ],
    );
  }
}
