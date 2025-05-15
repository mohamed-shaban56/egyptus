import 'package:egyptus/features/artificats/data/models/artificats_model.dart';
import 'package:egyptus/features/artificats/view/widgets/artificats_details_image_page_view.dart';
import 'package:egyptus/features/legends/view/legend_page.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class Section1 extends StatefulWidget {
  const Section1({super.key, required this.artificatsModel});

  final ArtificatsModel artificatsModel;

  @override
  State<Section1> createState() => _Section1State();
}

class _Section1State extends State<Section1> {
  String? imageFromCubit;
  PageController controller = pageController;
  void nextImage() => controller.nextPage(
      duration: Duration(milliseconds: 500), curve: Curves.linear);
  void prefImage() => controller.previousPage(
      duration: Duration(milliseconds: 500), curve: Curves.linear);
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PageView(
          controller: controller,
          children: [
            ArtificatsDetailsPageViewItem(
              image: widget.artificatsModel.image,
              name: widget.artificatsModel.name,
            ),
            ArtificatsDetailsPageViewItem(
              image: widget.artificatsModel.image1,
            ),
            ArtificatsDetailsPageViewItem(
              image: widget.artificatsModel.image2,
            ),
            ArtificatsDetailsPageViewItem(
              image: widget.artificatsModel.image3,
            ),
            ArtificatsDetailsPageViewItem(
              image: widget.artificatsModel.image4,
            ),
          ],
        ),
        Positioned(
          top: MediaQuery.sizeOf(context).height / 5,
          left: -10,
          child: IconButton(
              onPressed: prefImage,
              icon: Icon(
                Icons.chevron_left,
                color: Colors.white,
                size: 50,
              )),
        ),
        Positioned(
          top: MediaQuery.sizeOf(context).height / 5,
          right: -10,
          child: IconButton(
              onPressed: nextImage,
              icon: Icon(
                Icons.chevron_right,
                color: Colors.white,
                size: 50,
              )),
        ),
        Positioned(
          bottom: 20,
          left: MediaQuery.sizeOf(context).width / 2.7,
          child: SmoothPageIndicator(
            controller: controller,
            count: 5,
            effect:
                WormEffect(dotColor: Colors.white, dotHeight: 10, dotWidth: 20),
          ),
        )
      ],
    );
  }
}

  // // Spacer(),
            // Expanded(
            //     child: ArtificatsDetailsImageListview(
            //   artificatsModel: widget.artificatsModel,
            // )),