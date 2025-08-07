import 'package:egyptus/core/utliz/image_assets.dart';
import 'package:egyptus/features/hotel/preserntation/view/widget/hotel_search_widget.dart';
import 'package:flutter/material.dart';

class HotelHomeHeader extends StatelessWidget {
  const HotelHomeHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height / 3,
      width: double.infinity,
      decoration: BoxDecoration(
          image: DecorationImage(
              fit: BoxFit.cover,
              image: AssetImage(ImageAssets.hotelBackground))),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 23, left: 10),
            child: IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(
                  Icons.arrow_back,
                  color: Colors.white,
                  size: 26,
                )),
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: HotelSearchWidget(),
            ),
          ),
          Positioned(
            bottom: -5,
            left: 0,
            right: 0,
            child: Container(
              height: 20,
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  )),
            ),
          )
        ],
      ),
    );
  }
}
