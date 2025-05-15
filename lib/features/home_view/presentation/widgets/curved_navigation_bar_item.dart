import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/material.dart';

class CurvedNavigationItem extends StatelessWidget {
  const CurvedNavigationItem({
    super.key,
    required this.title,
    required this.icon,
  });
  final String title;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 20,
        ),
        Icon(
          icon,
          size: 30,
          color: Constant.mainColor,
        ),
        Text(title)
      ],
    );
  }
}
