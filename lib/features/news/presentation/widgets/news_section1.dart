import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/news/data/models/news_section_1.dart';
import 'package:flutter/material.dart';

class NewsSection1 extends StatelessWidget {
  const NewsSection1({super.key, required this.newsData});
  final NewsModelSection1 newsData;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 126,
          width: 248,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover, image: AssetImage(newsData.image))),
        ),
        Container(
          height: 230,
          width: 248,
          color: Constant.mainColor,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  newsData.title,
                  style: AppStyles.inikaRegular16,
                ),
                Spacer(),
                Row(
                  children: [
                    SizedBox(
                      width: 180,
                      child: Wrap(
                        children: [
                          Text(
                            newsData.desc,
                            style:
                                AppStyles.inikaRegular16.copyWith(fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    Spacer(),
                    Container(
                      height: 109,
                      width: 5,
                      color: Colors.white,
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}
