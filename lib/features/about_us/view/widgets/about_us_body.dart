import 'package:flutter/material.dart';

import 'about_us_define1.dart';
import 'about_us_define2.dart';
// import 'about_us_define3.dart';
import 'about_us_project_listview.dart';

class AboutUsBody extends StatelessWidget {
  const AboutUsBody({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 30,
        ),
        AboutUsDefine1(),
        SizedBox(
          height: 40,
        ),
        AboutUsDefine2(),
        SizedBox(
          height: 40,
        ),
        AboutUsProjectListview()
      ],
    );
  }
}
