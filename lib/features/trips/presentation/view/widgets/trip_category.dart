import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/trips/data/models/category_model.dart';
import 'package:egyptus/features/trips/presentation/manger/cubit/tripe_cubit.dart';

import 'package:egyptus/features/trips/presentation/view/widgets/categor_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripsCategory extends StatelessWidget {
  final CategoryModel categoryModel;

  const TripsCategory({super.key, required this.categoryModel});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        switch (categoryModel.title) {
          case 'historical':
            {
              BlocProvider.of<TripeCubit>(context)
                  .getTripe(categoryName: 'Fixed artifacts');
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CategorDetails(
                          backgroundimage:
                              ImageAssets.categorydetailsHistorical,
                        )),
              );
            }

            break;
          case 'mountain':
            {
              BlocProvider.of<TripeCubit>(context)
                  .getTripe(categoryName: 'Mountainous');
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CategorDetails(
                          backgroundimage: ImageAssets.categorydetailsMounten,
                        )),
              );
            }

            break;
          case 'safari':
            {
              BlocProvider.of<TripeCubit>(context)
                  .getTripe(categoryName: 'Safari');
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CategorDetails(
                          backgroundimage: ImageAssets.categorydetailsSafary,
                        )),
              );
            }

            break;
          case 'nile':
            {
              BlocProvider.of<TripeCubit>(context)
                  .getTripe(categoryName: 'Marine and Nile');

              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CategorDetails(
                          backgroundimage: ImageAssets.nileTripBackground,
                        )),
              );
            }

            break;
        }
      },
      child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            image: DecorationImage(
                fit: BoxFit.cover, image: AssetImage(categoryModel.image)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 30),
            child: Container(
              height: 50,
              width: 10,
              decoration: BoxDecoration(
                  image: DecorationImage(
                      fit: BoxFit.contain,
                      image: AssetImage(categoryModel.imageOftitle))),
            ),
          )),
    );
  }
}
