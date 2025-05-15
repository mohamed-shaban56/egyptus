import 'package:egyptus/features/news/presentation/widgets/news_page_section2.dart';
import 'package:flutter/material.dart';

class NewsPageSection2Listview extends StatelessWidget {
  NewsPageSection2Listview({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          NewsPageSection2(),
          SizedBox(
            width: 20,
          ),
          NewsPageSection2(),
        ],
      ),
    );
  }
}
