

// import 'package:flutter/material.dart';
// import '../../widgets/furniture_drawer.dart';
// import '../../widgets/room_canvas_2d.dart';

// class RoomBuilderScreen extends StatelessWidget {
//   const RoomBuilderScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Room Builder')),
//       drawer: const FurnitureDrawer(),
//       body: const RoomCanvas2D(),
//     );
//   }
// }

import 'package:flutter/material.dart';

class RoomBuilderScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Room'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.construction,
                size: 100,
                color: Colors.grey[400],
              ),
              SizedBox(height: 24),
              Text(
                'Room Builder',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Manual room creation coming soon!',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}