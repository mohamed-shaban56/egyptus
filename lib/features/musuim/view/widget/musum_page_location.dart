import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_cancellable_tile_provider/flutter_map_cancellable_tile_provider.dart';
import 'package:font_awesome_icon_class/font_awesome_icon_class.dart';
import 'package:latlong2/latlong.dart';

class MusumPageLocation extends StatelessWidget {
  const MusumPageLocation({super.key, required this.lat, required this.long});

  final double lat, long;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back,
                color: Colors.black,
              )),
        ),
        body: Column(
          children: [
            Expanded(
              child: FlutterMap(
                options:
                    MapOptions(initialCenter: LatLng(lat, long), maxZoom: 18),
                children: [
                  TileLayer(
                    urlTemplate:
                        'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                    userAgentPackageName: 'com.example.egyptus',
                    tileProvider: CancellableNetworkTileProvider(),
                  ),
                  MarkerLayer(markers: [
                    Marker(
                        point: LatLng(lat, long),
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
        ));
  }
}
