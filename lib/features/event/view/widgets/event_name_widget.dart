import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:flutter/material.dart';

class EventNameWidget extends StatefulWidget {
  const EventNameWidget({super.key, required this.name, required this.price});
  final int price;
  final String name;

  @override
  State<EventNameWidget> createState() => _EventNameWidgetState();
}

class _EventNameWidgetState extends State<EventNameWidget> {
  bool flag = false;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          clipeventTitle(name: widget.name),
          style: AppStyles.poppinsBold24
              .copyWith(fontSize: 17, color: Constant.mainColor),
        ),
        Spacer(),
        Container(
          decoration: BoxDecoration(
              color: Color(0xffFF0000), borderRadius: BorderRadius.circular(8)),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              child: Row(
                children: [
                  Text(
                    '${widget.price}',
                    style: AppStyles.poppinsSemiBold24.copyWith(fontSize: 22),
                  ),
                  SizedBox(
                    width: 5,
                  ),
                  Text(
                    r'$',
                    style: AppStyles.poppinsSemiBold24
                        .copyWith(fontSize: 22, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}

String clipeventTitle({required String name}) {
  List<String> words = name.trim().split(" ");
  if (words.length <= 4) {
    return words.join(" ");
  } else {
    return words.sublist(0, 3).join(" ");
  }
}
