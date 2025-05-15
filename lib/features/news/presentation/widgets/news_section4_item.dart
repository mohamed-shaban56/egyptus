import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/news/data/models/ancient_papel_news.dart';
import 'package:flutter/material.dart';

class NewsSection4Item extends StatelessWidget {
  const NewsSection4Item({super.key, required this.ancientPapelNews});
  final AncientPapelNews ancientPapelNews;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 80,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage(ancientPapelNews.image))),
        ),
        Text(
          maxLines: 2,
          ancientPapelNews.title,
          style: AppStyles.poppinsBold16.copyWith(fontSize: 12, height: 1),
        ),
        Text(
          maxLines: 2,
          ancientPapelNews.subTitle,
          style: AppStyles.interRegular10,
        ),
      ],
    );
  }
}
