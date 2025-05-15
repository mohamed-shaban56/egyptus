import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:flutter/material.dart';

class userImage extends StatelessWidget {
  const userImage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      ImageAssets.userImage,
      scale: 5,
    );
  }
}
