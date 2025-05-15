import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/news/data/models/news_section_1.dart';
import 'package:flutter/material.dart';

class NewsPageSection3 extends StatelessWidget {
  const NewsPageSection3({super.key, required this.newsSection3Data});
  final NewsModelSection1 newsSection3Data;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 142,
          width: 310,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(newsSection3Data.image))),
        ),
        SizedBox(
          width: 300,
          child: Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  newsSection3Data.title,
                  style: AppStyles.poppinsBold16.copyWith(fontSize: 13),
                ),
                Text(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  newsSection3Data.desc,
                  style: AppStyles.poppinsRegular13,
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
