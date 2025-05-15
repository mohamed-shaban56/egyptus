import 'package:flutter/material.dart';

import 'categories_list.dart';
import 'trip_category.dart';

class TripeCategoryListview extends StatelessWidget {
  const TripeCategoryListview({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
          padding: EdgeInsets.all(0),
          itemCount: categories.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 20,
            crossAxisSpacing: 10,
            childAspectRatio: .9,
            crossAxisCount: 2,
          ),
          itemBuilder: (context, index) => TripsCategory(
                categoryModel: categories[index],
              )),
    );
  }
}
