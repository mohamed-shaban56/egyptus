import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/trips/data/models/category_model.dart';

List<CategoryModel> categories = [
  CategoryModel(
    image: ImageAssets.historicalTrip,
    imageOftitle: '',
    title: 'historical',
  ),
  CategoryModel(
      image: ImageAssets.mountainTrip,
      imageOftitle: ImageAssets.mountainKeword,
      title: 'mountain'),
  CategoryModel(
      image: ImageAssets.safaryTrip,
      imageOftitle: ImageAssets.safariKeword,
      title: 'safari'),
  CategoryModel(
      image: ImageAssets.nileTrip,
      imageOftitle: ImageAssets.nileKeword,
      title: 'nile'),
];
