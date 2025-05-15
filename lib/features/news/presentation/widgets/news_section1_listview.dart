import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/news/data/models/news_section_1.dart';
import 'package:flutter/material.dart';

import 'news_section1.dart';

class NewsPageSection1Listview extends StatelessWidget {
  NewsPageSection1Listview({
    super.key,
  });
  final List<NewsModelSection1> section1Data = [
    NewsModelSection1(
        title: 'Umm Kulthum Museum',
        image: ImageAssets.newsSection1OmKalthom,
        desc:
            'To celebrate 2025 as the "Year of Umm Kulthum," the museum will be open to the public free of charge all year round, featuring exhibitions and events highlighting the life and works of the legendary singer.'),
    NewsModelSection1(
        title: 'Sharm El-Sheikh to Host Africa Tourism Forum May 2025',
        image: ImageAssets.newsSection1SharmElShekh,
        desc:
            'Over 3,000 companies from 50 countries and 45 airlines from 20 countries are attending.Deals worth hundreds of millions of dollars are expected.'),
    NewsModelSection1(
        title: 'The grand egyption museum',
        image: ImageAssets.newsSection1GrundMusume,
        desc:
            'The official opening is expected in the summer of 2025, marking a significant global cultural event.')
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 363,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: section1Data.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(right: 15),
          child: NewsSection1(
            newsData: section1Data[index],
          ),
        ),
      ),
    );
  }
}
