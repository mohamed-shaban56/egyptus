// IconButton(
                            // onPressed: () {
                            //   Get.dialog(AlertDialog(
                            //     shape: RoundedRectangleBorder(
                            //         borderRadius: BorderRadius.circular(15)),
                            //     content: Container(
                            //       height: 300,
                            //       width: 250,
                            //       color: Colors.white,
                            //       child: FlutterMap(
                            //         options: MapOptions(
                            //             initialCenter: LatLng(30.0444, 31.2358),
                            //             maxZoom: 20,
                            //             onTap: (TapPosition, Point) {
                            //               setState(() {
                            //                 marker.add(Marker(
                            //                     point: Point,
                            //                     child: Icon(
                            //                       FontAwesomeIcons.locationDot,
                            //                       size: 23,
                            //                       color: Colors.red,
                            //                     )));
                            //               });
                            //             }),
                            //         children: [
                            //           TileLayer(
                            //             urlTemplate:
                            //                 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                            //             userAgentPackageName:
                            //                 'com.example.egyptus',
                            //             tileProvider:
                            //                 CancellableNetworkTileProvider(),
                            //           ),
                            //           MarkerLayer(markers: marker)
                            //         ],
                            //       ),
                            //     ),
                            //     actions: [
                            //       Row(
                            //         mainAxisAlignment: MainAxisAlignment.start,
                            //         children: [
                            //           TextButton(
                            //               onPressed: () {
                            //                 Get.back();
                            //               },
                            //               child: Text(
                            //                 'Cancel',
                            //                 style: TextStyle(fontSize: 20),
                            //               )),
                            //           TextButton(
                            //               onPressed: () {
                            //                 LatLng? lastPosition =
                            //                     marker.last.point;
                            //                 log("$lastPosition");
                            //                 Get.back();
                            //               },
                            //               child: Text(
                            //                 'ok',
                            //                 style: TextStyle(fontSize: 20),
                            //               )),
                            //         ],
                            //       )
                            //     ],
                            //   ));
                            // },
                            // icon: Icon(
                            //   FontAwesomeIcons.locationDot,
                            //   color: Colors.red,
                            // ))