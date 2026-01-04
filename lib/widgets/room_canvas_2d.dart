// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/room_provider.dart';

// class RoomCanvas2D extends StatelessWidget {
//   const RoomCanvas2D({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final room = context.watch<RoomProvider>();

//     return Center(
//       child: Container(
//         width: 300,
//         height: 300,
//         decoration: BoxDecoration(border: Border.all(color: Colors.black)),
//         child: Stack(
//           children: room.placedItems.map((item) {
//             return Positioned(
//               left: 50,
//               top: 50,
//               child: Container(
//                 width: 40,
//                 height: 40,
//                 color: Colors.blueAccent,
//                 child: Center(
//                   child: Text(
//                     item.name.substring(0, 1),
//                     style: const TextStyle(color: Colors.white),
//                   ),
//                 ),
//               ),
//             );
//           }).toList(),
//         ),
//       ),
//     );
//   }
// }
