import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/userProfile/data/user_profile_model.dart';

List<UserProfileModel> userprofileList = [
  UserProfileModel(
      title: 'Transportation',
      subTitle: 'Explore the transportation options you’ve booked',
      image: ImageAssets.userProfileTransport),
  UserProfileModel(
    title: 'Event',
    subTitle: 'Check out the events and activities you’ve registered',
    image: ImageAssets.homeEvent,
  ),
  UserProfileModel(
    title: 'Guide',
    subTitle: 'Discover the tour guides you’ve previously booked',
    image: ImageAssets.ourservicesGuide,
  ),
];
