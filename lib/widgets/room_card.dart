


// import 'package:flutter/material.dart';
// import '../models/room_model.dart';

// class RoomCard extends StatelessWidget {
//   final RoomModel room;
//   const RoomCard({super.key, required this.room});

//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       child: ListTile(
//         title: Text(room.name),
//         subtitle: Text('${room.width}m x ${room.depth}m'),
//         trailing: const Icon(Icons.arrow_forward),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';

class RoomCard extends StatelessWidget {
  final String roomName;
  final int itemCount;
  final String lastModified;

  RoomCard({
    required this.roomName,
    required this.itemCount,
    required this.lastModified,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Color(0xFF0058AB).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.meeting_room,
              color: Color(0xFF0058AB),
              size: 30,
            ),
          ),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  roomName,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '$itemCount items • $lastModified',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }
}

// ============================================================================
// screens/manual_room/room_builder_screen.dart
// ============================================================================
