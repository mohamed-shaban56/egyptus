import 'package:egyptus/core/style.dart';
import 'package:egyptus/features/ancintTimes/data/model/ancient_time_model.dart';
import 'package:egyptus/features/ancintTimes/views/widets/ancinent_page_details.dart';
import 'package:flutter/material.dart';
import 'package:timeline_tile/timeline_tile.dart';

// ignore: must_be_immutable
class AnicentTimeImplement extends StatefulWidget {
  AnicentTimeImplement(
      {super.key, required this.isfirst, required this.ancientTimeModel});
  bool isfirst;
  final AncientTimeModel ancientTimeModel;
  @override
  State<AnicentTimeImplement> createState() => _AnicentTimeImplementState();
}

class _AnicentTimeImplementState extends State<AnicentTimeImplement> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: TimelineTile(
          isFirst: widget.isfirst,
          beforeLineStyle: LineStyle(
            color: Color(0xFFEBD778),
          ),
          indicatorStyle: IndicatorStyle(
              width: 48,
              height: 48,
              indicator: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.network(
                  "https://egyptos.runasp.net/${widget.ancientTimeModel.image}",
                  fit: BoxFit.cover,
                ),
              ),
              color: Colors.blue),
          alignment: TimelineAlign.start,
          endChild: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Text(
                    clipAncintTimetitle(widget.ancientTimeModel.title,
                        widget.ancientTimeModel.title.length),
                    style: Style.inknutAntiquaFont.copyWith(fontSize: 14),
                  )),
              Row(
                children: [
                  SizedBox(
                    width: 20,
                  ),
                  Text(
                      "${clipAncintTimeDes(widget.ancientTimeModel.desc, widget.ancientTimeModel.desc.length)}...",
                      style: Style.inknutAntiquaFont.copyWith(fontSize: 13)),
                  Spacer(),
                  IconButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => AncinentPageDetails(
                                      ancientTimedata: widget.ancientTimeModel,
                                    )));
                      },
                      icon: Icon(
                        Icons.chevron_right,
                        color: Color(0xFFEBD778),
                      ))
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Divider(
                  thickness: 2,
                  color: Color(0xFFEBD778),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  String clipAncintTimeDes(String text, int length) {
    String ancinetTimeDesc = length >= 26 ? text.substring(0, 26) : text;
    return ancinetTimeDesc;
  }
}

String clipAncintTimetitle(String text, int length) {
  String ancinetTimeDesc = length >= 21 ? text.substring(0, 21) : text;
  return ancinetTimeDesc;
}
