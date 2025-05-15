import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/musuim/data/musum_model.dart';
import 'package:egyptus/features/musuim/view/musum_page_details.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
// import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';

class MusumPageItem extends StatefulWidget {
  const MusumPageItem(
      {super.key, required this.musumModel, required this.governMent});
  final MusumModel musumModel;
  final String governMent;

  @override
  State<MusumPageItem> createState() => _MusumPageItemState();
}

class _MusumPageItemState extends State<MusumPageItem> {
  bool flage = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => MusumPageDetails(
                      musumModel: widget.musumModel,
                    )));
      },
      child: Column(
        children: [
          Container(
            height: 130,
            width: 172,
            decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(
                      'https://egyptos.runasp.net/${widget.musumModel.image}')),
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15), topRight: Radius.circular(15)),
            ),
          ),
          Container(
            height: 130,
            width: 172,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(15),
                  bottomRight: Radius.circular(15)),
              color: Color(0xffE6D99A),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Wrap(
                    children: [
                      Text(
                        clipText(
                            name: widget.musumModel.name,
                            length: widget.musumModel.name.length),
                        style:
                            AppStyles.poppinsSemiBold24.copyWith(fontSize: 20),
                      ),
                    ],
                  ),
                  Spacer(),
                  Row(
                    children: [
                      Row(
                        children: [
                          Icon(
                            FontAwesomeIcons.locationDot,
                            color: Colors.red,
                          ),
                        ],
                      ),
                      Text(
                        widget.governMent,
                        style: AppStyles.poppinsSemiBold14,
                      ),
                      Spacer(),
                      IconButton(
                          padding: EdgeInsets.all(0),
                          onPressed: () {
                            setState(() {
                              flage = !flage;
                            });
                          },
                          icon: flage
                              ? Icon(
                                  Icons.favorite,
                                  color: Colors.red,
                                  size: 25,
                                )
                              : Icon(
                                  FontAwesomeIcons.heart,
                                  size: 25,
                                ))
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String clipText({required String name, required int length}) {
  String names = length > 13 ? name.substring(0, 13) : name;
  return names;
}
