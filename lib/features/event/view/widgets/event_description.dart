import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';

class EventDescription extends StatelessWidget {
  const EventDescription({
    super.key,
    required this.description,
  });
  final String description;
  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Text(
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
          description,
          style: AppStyles.poppinsRegular14,
        )
      ],
    );
  }
}
