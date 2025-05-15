import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/artificats/data/models/artificats_model.dart';
import 'package:egyptus/features/artificats/view/widgets/aartificats_details_body_info.dart';
import 'package:egyptus/features/artificats/view/widgets/artificats_details_body_date.dart';
import 'package:egyptus/features/artificats/view/widgets/build_flutter_map.dart';
import 'package:egyptus/features/artificats/view/widgets/section1.dart';
import 'package:flutter/material.dart';

class ArtificatsDetailsBody extends StatelessWidget {
  const ArtificatsDetailsBody({
    super.key,
    required this.artificatsModel,
  });

  final ArtificatsModel artificatsModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Section1(
            artificatsModel: artificatsModel,
          ),
        ),
        Expanded(
            child: Container(
          color: Constant.mainColor,
          child: Padding(
            padding: const EdgeInsets.all(30),
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                    child: ArtificatsDetailsBodyInfo(
                  desc: artificatsModel.desc,
                )),
                SliverToBoxAdapter(
                  child: Divider(
                    height: 40,
                    thickness: 1,
                    color: Color(0xffEBD778),
                  ),
                ),
                ArtificatsDetailsBodyData(
                  artificatsModel: artificatsModel,
                ),
                SliverToBoxAdapter(
                  child: Divider(
                    height: 40,
                    thickness: 1,
                    color: Color(0xffEBD778),
                  ),
                ),
                SliverToBoxAdapter(
                    child: BuildFlutterMap(
                  long: artificatsModel.long,
                  lat: artificatsModel.lat,
                )),
              ],
            ),
          ),
        )),
      ],
    );
  }
}
