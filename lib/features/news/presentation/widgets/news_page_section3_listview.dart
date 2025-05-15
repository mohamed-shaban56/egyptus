import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/news/data/models/news_section_1.dart';
import 'package:egyptus/features/news/presentation/widgets/news_page_section3.dart';
import 'package:flutter/material.dart';

class NewsPageSection3Listview extends StatelessWidget {
  NewsPageSection3Listview({
    super.key,
  });
  final List<NewsModelSection1> section3Data = [
    NewsModelSection1(
        title: 'Grand Egyptian Museum Opening',
        image: ImageAssets.newsSection1GrundMusume,
        desc:
            'from the Grand Egyptian Museum opening to exciting new tourist experiences.'),
    NewsModelSection1(
        title: 'Giza Pyramids Development ',
        image: ImageAssets.newsSection2Pyramids,
        desc:
            'The Egyptian government is developing the Giza Pyramids area to enhance infrastructure and visitor services, making it a top global tourist destination.'),
    NewsModelSection1(
        title: ' Ras El Hekma Project',
        image: ImageAssets.newsSection2See,
        desc:
            'It’s positioned as a luxury coastal destination in the North Coast. Aimed at attracting highspending international tourists.It’s expected to greatly impact the tourism, aviation, and real estate sectors.'),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 270,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: section3Data.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(right: 15),
          child: NewsPageSection3(
            newsSection3Data: section3Data[index],
          ),
        ),
      ),
    );
  }
}
