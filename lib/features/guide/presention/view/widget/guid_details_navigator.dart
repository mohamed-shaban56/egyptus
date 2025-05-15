import 'package:egyptus/features/guide/presention/view/guide_papge_component.dart';
import 'package:flutter/material.dart';

class GuideDetailsNavigator extends StatelessWidget {
  const GuideDetailsNavigator({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, GuidePapgeComponent.id);
      },
      child: Container(
        height: 50,
        width: 75,
        decoration: BoxDecoration(
            color: Color(0xffEBD778), borderRadius: BorderRadius.circular(16)),
        child: Transform.rotate(
          angle: 3.14,
          child: Icon(
            Icons.west,
            size: 50,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
