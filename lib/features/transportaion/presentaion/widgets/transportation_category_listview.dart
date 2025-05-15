import 'package:egyptus/features/transportaion/presentaion/widgets/transportation_category.dart';
import 'package:flutter/material.dart';

import 'transportition_category_list.dart';

class TransportationCategoryListview extends StatelessWidget {
  const TransportationCategoryListview({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 83,
      child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: categoryData.length,
          itemBuilder: (context, index) => Padding(
                padding: const EdgeInsets.only(right: 10),
                child: TransportationCategory(
                  transportCategoryModel: categoryData[index],
                  index: index,
                ),
              )),
    );
  }
}
