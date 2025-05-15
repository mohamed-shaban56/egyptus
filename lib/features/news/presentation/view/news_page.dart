import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/news/presentation/widgets/news_page_section2_listview.dart';
import 'package:egyptus/features/news/presentation/widgets/news_page_section3_listview.dart';
import 'package:egyptus/features/news/presentation/widgets/news_page_section4.dart';
// import 'package:egyptus/features/news/presentation/widgets/news_page_section2_listview.dart';
// import 'package:egyptus/features/news/presentation/widgets/news_page_section3_listview.dart';
import 'package:flutter/material.dart';
// // import '../widgets/news_page_section4.dart';
import '../widgets/news_section1_listview.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});
  static const id = 'NewsPage';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            padding: EdgeInsets.only(top: 20, left: 20),
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(
              Icons.arrow_back,
              color: Colors.black,
              size: 27,
            )),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text(
              'News',
              style: AppStyles.poppinsMedum32,
            ),
            SizedBox(
              height: 20,
            ),
            NewsPageSection1Listview(),
            SizedBox(
              height: 20,
            ),
            NewsPageSection2Listview(),
            SizedBox(
              height: 13,
            ),
            Text(
              'Some upcoming tourism-related events in Egypt for 2025.',
              style: AppStyles.inikaBold21,
            ),
            SizedBox(
              height: 20,
            ),
            NewsPageSection3Listview(),
            NewsPageSection4(),
          ],
        ),
      ),
    );
  }
}
