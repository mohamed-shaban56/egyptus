import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:egyptus/core/utliz/constant.dart';
import 'package:egyptus/features/hotel/data/model/hotel_model.dart';
import 'package:egyptus/features/hotel/preserntation/view/widget/hotel_details_info.dart';
import 'package:egyptus/features/hotel/preserntation/view/widget/hotel_info_Section1.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_cancellable_tile_provider/flutter_map_cancellable_tile_provider.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
import 'package:latlong2/latlong.dart';
import 'widget/hotel_details_image.dart';

class HotelDetails extends StatefulWidget {
  const HotelDetails({super.key, required this.hotelModel});

  final HotelModel hotelModel;

  @override
  State<HotelDetails> createState() => _HotelDetailsState();
}

class _HotelDetailsState extends State<HotelDetails> {
  bool flage = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            TextButton(
              onPressed: () {
                setState(() {
                  flage = !flage;
                });
              },
              child: flage
                  ? Wrap(
                      children: [
                        Text(
                          widget.hotelModel.name,
                          style: AppStyles.poppinsSemiBold24
                              .copyWith(color: Color(0xff020032)),
                        ),
                      ],
                    )
                  : Text(
                      "${getTextFormate(widget.hotelModel.name, widget.hotelModel.name.length)}...",
                      style: AppStyles.poppinsSemiBold24
                          .copyWith(color: Color(0xff020032)),
                    ),
            ),
            Expanded(
              flex: 2,
              child: Container(
                color: Constant.mainColor,
                child: Padding(
                  padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
                  child: Column(
                    children: [
                      Expanded(
                        child: HotelDetailsImage(
                          image: widget.hotelModel.image,
                        ),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      HotelDetailsInfo(
                        hotelModel: widget.hotelModel,
                      )
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Expanded(
              child: FlutterMap(
                options: MapOptions(
                    initialCenter: LatLng(widget.hotelModel.late as double,
                        widget.hotelModel.long as double),
                    maxZoom: 18),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.egyptus',
                    tileProvider: CancellableNetworkTileProvider(),
                  ),
                  MarkerLayer(markers: [
                    Marker(
                        point: LatLng(widget.hotelModel.late as double,
                            widget.hotelModel.long as double),
                        child: Icon(
                          FontAwesomeIcons.locationDot,
                          size: 20,
                          color: Colors.red,
                        ))
                  ])
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
