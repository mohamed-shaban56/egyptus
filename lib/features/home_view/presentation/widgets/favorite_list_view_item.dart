import 'package:egyptus/features/home_view/presentation/widgets/favorite_image.dart';
import 'package:egyptus/features/home_view/presentation/widgets/favorite_info.dart';

import 'package:flutter/material.dart';

class FavoritePageListViewItem extends StatelessWidget {
  const FavoritePageListViewItem(
      {super.key, required this.object, required this.index});
  final dynamic object;

  final int index;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(16)),
      child: Row(
        children: [
          FavoriteImage(object: object),
          Expanded(child: FavoriteInfo(object: object, index: index))
        ],
      ),
    );
  }
}
