import 'package:egyptus/features/guide/data/model/guide_category_model.dart';
import 'package:egyptus/features/guide/presention/manger/cubit/guide_cubit.dart';
import 'package:egyptus/features/guide/presention/view/widget/build_guide_category.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GuideDetailsCategoryListview extends StatefulWidget {
  const GuideDetailsCategoryListview({
    super.key,
  });

  @override
  State<GuideDetailsCategoryListview> createState() =>
      _GuideDetailsCategoryListviewState();
}

class _GuideDetailsCategoryListviewState
    extends State<GuideDetailsCategoryListview> {
  List<GuideCategoryModel> categoryData = [
    GuideCategoryModel(title: 'All', width: 40),
    GuideCategoryModel(title: 'Expertise', width: 86),
    GuideCategoryModel(title: 'Price', width: 66),
    GuideCategoryModel(title: 'Rate', width: 60),
  ];
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 22,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categoryData.length,
          itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(right: 5),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      currentIndex = index;
                    });
                    if (index == 0) {
                      BlocProvider.of<GuideCubit>(context).getAllGuideData();
                    } else if (index == 1) {
                      BlocProvider.of<GuideCubit>(context)
                          .getMaxExperinceGuideData();
                    } else if (index == 2) {
                      BlocProvider.of<GuideCubit>(context)
                          .getMaxPriceGuideData();
                    } else if (index == 3) {
                      BlocProvider.of<GuideCubit>(context)
                          .getMaxRateGuideData();
                    }
                  },
                  child: BuildGuideCategory(
                    guideCategoryModel: categoryData[index],
                    index: currentIndex == index,
                  ),
                ),
              )),
    );
  }
}
