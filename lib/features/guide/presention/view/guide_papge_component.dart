import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/guide/presention/manger/cubit/book_guide_cubit.dart';

import 'package:egyptus/features/guide/presention/manger/cubit/guide_cubit.dart';

import 'package:egyptus/features/guide/presention/view/widget/top_rataed_guide.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'widget/guide_details_category_listview.dart';
import 'widget/guide_details_image.dart';
import 'widget/guide_listview.dart';

class GuidePapgeComponent extends StatelessWidget {
  const GuidePapgeComponent({super.key});
  static const id = 'GuidePapgeDetails';
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => GuideCubit()..getAllGuideData(),
        ),
        BlocProvider(
          create: (context) => BookGuideCubit(),
        )
      ],
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: GuideDetailsImage()),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 10,
              ),
            ),
            SliverToBoxAdapter(
              child: Row(
                children: [
                  SizedBox(
                    width: 10,
                  ),
                  Image.asset(ImageAssets.guideDetailsCategoryIcon),
                  SizedBox(
                    width: 10,
                  ),
                  Expanded(child: GuideDetailsCategoryListview()),
                ],
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.only(top: 20, left: 20, right: 20),
              sliver: SliverToBoxAdapter(child: Guidlistview()),
            ),
            SliverToBoxAdapter(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Top Rated',
                    style: GoogleFonts.dmSerifText(fontSize: 24, height: 6),
                  ),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: SizedBox(height: 300, child: TopRatedGuide()),
              ),
            )
          ],
        ),
      ),
    );
  }
}
