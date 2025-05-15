import 'package:egyptus/core/utliz/app_styls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_cancellable_tile_provider/flutter_map_cancellable_tile_provider.dart';
import 'package:latlong2/latlong.dart';

class BuildFlutterMap extends StatelessWidget {
  const BuildFlutterMap({super.key, required this.lat, required this.long});
  final num lat, long;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Find location in google maps',
          style: AppStyles.poppinsRegular14.copyWith(color: Color(0xffEBD778)),
        ),
        SizedBox(
          height: 15,
        ),
        SizedBox(
          height: 200,
          width: double.infinity,
          child: FlutterMap(
            options: MapOptions(
                initialCenter: LatLng(lat as double, long as double),
                maxZoom: 18),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.egyptus',
                tileProvider: CancellableNetworkTileProvider(),
              ),
              MarkerLayer(markers: [
                Marker(
                    point: LatLng(lat as double, long as double),
                    child: Icon(
                      Icons.location_on,
                      size: 40,
                      color: Colors.red,
                    ))
              ])
            ],
          ),
        ),
      ],
    );
  }
}
