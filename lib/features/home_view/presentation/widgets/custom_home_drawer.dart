import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/core/utliz/user_info.dart';
import 'package:egyptus/features/about_us/view/about_us.dart';
import 'package:egyptus/features/home_view/presentation/views/home_view.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomHomeDrawer extends StatefulWidget {
  const CustomHomeDrawer({
    super.key,
  });

  @override
  State<CustomHomeDrawer> createState() => _CustomHomeDrawerState();
}

class _CustomHomeDrawerState extends State<CustomHomeDrawer> {
  Map<String, dynamic> userInfo = UserInfo.getUserInfo();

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
                padding: const EdgeInsets.only(top: 100),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 15,
                    ),
                    SizedBox(
                      width: 50,
                      child: Image.asset(
                        ImageAssets.userImage,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 10,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: FittedBox(
                            child: Text(
                              '${userInfo['firstName']} ${userInfo['lastName']}',
                              style: AppStyles.poppinsRegular14
                                  .copyWith(color: Colors.white),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: FittedBox(
                            child: Text(
                              '${userInfo['email']}',
                              style: AppStyles.poppinsRegular14
                                  .copyWith(color: Colors.white, fontSize: 12),
                            ),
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
        GestureDetector(
          onTap: () {
            launchUrl(
                Uri.parse("https://chat.whatsapp.com/CgUFMdXK6ifD7NdkJrAdWp"));
          },
          child: ListTile(
            leading: Icon(Icons.phone),
            title: Text('Contact Us'),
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
