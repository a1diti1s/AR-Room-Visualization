// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/furniture_provider.dart';
// import '../providers/room_provider.dart';

// class FurnitureDrawer extends StatelessWidget {
//   const FurnitureDrawer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final furniture = context.watch<FurnitureProvider>();
//     final room = context.read<RoomProvider>();

//     return Drawer(
//       child: ListView(
//         children: furniture.items.map((item) {
//           return ListTile(
//             title: Text(item.name),
//             onTap: () {
//               room.addItem(item);
//               Navigator.pop(context);
//             },
//           );
//         }).toList(),
//       ),
//     );
//   }
// }
