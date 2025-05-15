import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/home_view/data/home_model.dart';
import 'package:egyptus/features/home_view/data/our_services_model.dart';

final List<HomeModel> homeItemData = [
  HomeModel(image: ImageAssets.homeTripe, title: 'Trips'),
  HomeModel(
    image: ImageAssets.homeArtificts,
    title: 'Artifacts',
  ),
  HomeModel(
    image: ImageAssets.homeEvent,
    title: 'Events',
  ),
  HomeModel(
    image: ImageAssets.homeMusum,
    title: 'Museums',
  ),
];
final List<HomeModel> allhomeItemData = [
  HomeModel(image: ImageAssets.homeTripe, title: 'Trips'),
  HomeModel(
    image: ImageAssets.homeArtificts,
    title: 'Artifacts',
  ),
  HomeModel(
    image: ImageAssets.homeEvent,
    title: 'Events',
  ),
  HomeModel(
    image: ImageAssets.homeMusum,
    title: 'Museums',
  ),
  HomeModel(
    image: ImageAssets.homeLegend,
    title: 'Legends',
  ),
  HomeModel(
    image: ImageAssets.homeAncientTime,
    title: 'Ancient Times',
  ),
];
List<OurServicesModel> ourServicesList = [
  OurServicesModel(
      title: 'Transports',
      desc:
          'lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs. ',
      image: ImageAssets.ourservicesTransport),
  OurServicesModel(
      title: 'Hotels',
      desc:
          'lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs. ',
      image: ImageAssets.ourservicesHotel),
  OurServicesModel(
      title: 'Tour Guides',
      desc:
          'lorem ipsum, or lipsum as it is sometimes known, is dummy text used in laying out print, graphic or web designs. ',
      image: ImageAssets.ourservicesGuide)
];
