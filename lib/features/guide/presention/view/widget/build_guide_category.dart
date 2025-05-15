import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/guide/data/model/guide_category_model.dart';
import 'package:flutter/material.dart';

class BuildGuideCategory extends StatelessWidget {
  const BuildGuideCategory(
      {super.key, required this.guideCategoryModel, required this.index});
  final GuideCategoryModel guideCategoryModel;
  final bool index;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 22,
      width: guideCategoryModel.width,
      decoration: BoxDecoration(
          color: index ? Constant.mainColor : Colors.white,
          border: Border.all(),
          borderRadius: BorderRadius.circular(4)),
      child: Center(
        child: Text(
          guideCategoryModel.title,
          style: AppStyles.poppinsRegular12.copyWith(
            color: index ? Colors.white : Colors.black,
          ),
        ),
      ),
    );
  }
}
