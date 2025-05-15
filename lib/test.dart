// import 'dart:ui';

// import 'package:flutter/material.dart';

// class BlurEffectExample extends StatefulWidget {
//   @override
//   _BlurEffectExampleState createState() => _BlurEffectExampleState();
// }

// class _BlurEffectExampleState extends State<BlurEffectExample> {
//   bool isBlurred = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           // الخلفية
//           Image.network(
//             "https://source.unsplash.com/random/800x600",
//             fit: BoxFit.cover,
//             width: double.infinity,
//             height: double.infinity,
//           ),

//           // التأثير عند التفعيل
//           if (isBlurred)
//             Positioned.fill(
//               child: BackdropFilter(
//                 filter:
//                     ImageFilter.blur(sigmaX: 10, sigmaY: 10), // درجة التمويه
//                 child: Container(
//                   color: Colors.black.withOpacity(0.2), // لون شفاف
//                 ),
//               ),
//             ),z

//           // زر التفعيل
//           Center(
//             child: ElevatedButton(
//               onPressed: () {
//                 setState(() {
//                   isBlurred = !isBlurred; // تبديل حالة التمويه
//                 });
//               },
//               child: Text(isBlurred ? "إزالة التمويه" : "تفعيل التمويه"),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
