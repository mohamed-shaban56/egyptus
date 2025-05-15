import 'package:egyptus/features/artificats/manger/show_image_cubit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ArtificatsDetailasImage extends StatelessWidget {
  const ArtificatsDetailasImage({super.key, required this.image});
  final String image;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: GestureDetector(
        onTap: () {
          BlocProvider.of<ShowImageCubit>(context).getImage(image);
        },
        child: Container(
          height: 80,
          width: 60,
          decoration: BoxDecoration(
              image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage("https://egyptos.runasp.net/${image}"))),
        ),
      ),
    );
  }
}
