import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/news/presentation/widgets/news_section4_item.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../data/models/ancient_papel_news.dart';

class NewsPageSection4 extends StatelessWidget {
  NewsPageSection4({
    super.key,
  });
  final List<AncientPapelNews> data = [
    AncientPapelNews(
        image: ImageAssets.newsGeneral1,
        subTitle:
            "'In Saqqara, the Egyptian-Japanese archaeological mission uncovered tombs, mastabas, and burials, shedding new light on the area's rich history.'",
        title: 'Lost City of Akhenaten Explored'),
    AncientPapelNews(
        image: ImageAssets.newsGeneral2,
        subTitle:
            "'In Saqqara, the Egyptian-Japanese archaeological mission uncovered tombs, mastabas, and burials, shedding new light on the area's rich history.'",
        title: 'Tomb of Pharaoh Thutmose II Unearthed'),
    AncientPapelNews(
        image: ImageAssets.newsGeneral3,
        subTitle:
            "'In Saqqara, the Egyptian-Japanese archaeological mission uncovered tombs, mastabas, and burials, shedding new light on the area's rich history.'",
        title: 'New Discoveries in Saqqara'),
  ];
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'What’s new?',
          style: GoogleFonts.inika(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        SizedBox(
          height: 20,
        ),
        Container(
          height: 130,
          width: 359,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage("asset/image/Mask group-3.png"))),
        ),
        Text("'Discovery of Pharaoh Thutmose II's Tomb'",
            style:
                GoogleFonts.inika(fontSize: 16, fontWeight: FontWeight.w700)),
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Wrap(
            children: [
              Text(
                  maxLines: 2,
                  ' In the Valley of the Kings near Luxor,  a joint British-Egyptian archaeological team discovered the tomb of Pharaoh Thutmose II, who ruled Egypt from 1493 to 1479 BC. This marks the first discovery of a pharaohs tomb since King Tutankhamun’s  tomb was found in 1922',
                  style: AppStyles.poppinsRegular12)
            ],
          ),
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          children: data
              .map((e) => Expanded(
                      child: Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: NewsSection4Item(ancientPapelNews: e),
                  )))
              .toList(),
        )
      ],
    );
  }
}
