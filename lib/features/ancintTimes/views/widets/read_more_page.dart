import 'package:egyptus/core/style.dart';
import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/ancintTimes/views/widets/ancint_page_item_image.dart';
import 'package:flutter/material.dart';

class ReadMorePage extends StatelessWidget {
  const ReadMorePage(
      {super.key,
      required this.desc,
      required this.image,
      required this.title});
  final String desc, image, title;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
                image: DecorationImage(
                    fit: BoxFit.cover,
                    image: NetworkImage("https://egyptos.runasp.net/$image"))),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                    padding: EdgeInsets.only(top: 20, left: 20),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(
                      Icons.arrow_back,
                      color: Colors.white,
                      size: 27,
                    )),
                Expanded(
                  child: Container(
                      margin: EdgeInsets.all(30),
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Color(0xFF020032),
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(50),
                              bottomRight: Radius.circular(50))),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 20,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 25),
                            child: Text(
                              title,
                              style: Style.inknutAntiquaFont
                                  .copyWith(fontSize: 22),
                            ),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          AnicientPageItemImage(
                            height: 126,
                            width: 123,
                            image: image,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Wrap(
                              children: [
                                Text(
                                  maxLines: 16,
                                  desc,
                                  style: AppStyles.inikaRegular16
                                      .copyWith(color: Color(0xffEBD778)),
                                )
                              ],
                            ),
                          )
                        ],
                      )),
                ),
              ],
            ),
          ),
        ),
      ],
    ));
  }
}
