import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/features/ancintTimes/views/widets/anicent_times.dart';
import 'package:egyptus/features/artificats/view/artificats_page.dart';
import 'package:egyptus/features/event/view/event_page.dart';
import 'package:egyptus/features/home_view/data/home_model.dart';
import 'package:egyptus/features/legends/view/legend_page.dart';
import 'package:egyptus/features/musuim/view/musume_page.dart';
import 'package:egyptus/features/trips/presentation/view/trips_page.dart';
import 'package:flutter/material.dart';

class buildListViewItem extends StatelessWidget {
  const buildListViewItem({
    super.key,
    required this.homeModel,
  });
  final HomeModel homeModel;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        switch (homeModel.title) {
          case 'Trips':
            Navigator.pushNamed(context, TripsPage.id);
            break;
          case 'Events':
            Navigator.pushNamed(context, EventPage.id);
            break;
          case 'Museums':
            Navigator.pushNamed(context, MusumePage.id);
            break;
          case 'Artifacts':
            Navigator.pushNamed(context, ArtificatsPage.id);
            break;
          case 'Legends':
            Navigator.pushNamed(context, LegendPage.id);
            break;
          case 'Epochs':
            Navigator.pushNamed(context, AnicentTimes.id);
            break;
        }
      },
      child: Container(
        height: 50,
        width: 100,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
                fit: BoxFit.cover, image: AssetImage(homeModel.image))),
        child: Stack(
          children: [
            Positioned(
              top: 40,
              left: homeModel.title == "Trips"
                  ? 40
                  : homeModel.title == "Museums"
                      ? 10
                      : 25,
              child: FittedBox(
                child: Text(
                  homeModel.title,
                  style: AppStyles.poppinsMedum32
                      .copyWith(color: Color(0xffF8F8F0), fontSize: 28),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
