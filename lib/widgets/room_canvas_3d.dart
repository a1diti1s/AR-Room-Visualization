// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import '../providers/room_provider.dart';

// class RoomCanvas3D extends StatelessWidget {
//   const RoomCanvas3D({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final roomProvider = Provider.of<RoomProvider>(context);
//     final room = roomProvider.currentRoom;

//     return Container(
//       color: Colors.grey[900],
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(
//               Icons.view_in_ar,
//               size: 80,
//               color: Colors.white70,
//             ),
//             const SizedBox(height: 24),
//             const Text(
//               '3D View',
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 24,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             const SizedBox(height: 12),
//             const Padding(
//               padding: EdgeInsets.symmetric(horizontal: 32),
//               child: Text(
//                 '3D rendering will be implemented here.\nYou\'ll be able to visualize your room in 3D.',
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: Colors.white70,
//                   fontSize: 16,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 32),
//             if (room != null) ...[
//               _buildRoomInfo('Room Name', room.name),
//               _buildRoomInfo('Dimensions', '${room.width}m × ${room.height}m'),
//               _buildRoomInfo('Furniture', '${room.furniture?.length ?? 0} items'),
//             ],
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildRoomInfo(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Text(
//             '$label: ',
//             style: const TextStyle(
//               color: Colors.white70,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           Text(
//             value,
//             style: const TextStyle(
//               color: Colors.white,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class RoomCanvas3D extends StatelessWidget {
  const RoomCanvas3D({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        '3D Room Preview\n(model_viewer_plus here)',
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}
