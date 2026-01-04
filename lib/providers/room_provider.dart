// // import 'package:flutter/material.dart';
// // import '../models/furniture_model.dart';

// // class RoomProvider extends ChangeNotifier {
// //   final List<FurnitureCatalogItem> placedItems = [];

// //   void addItem(FurnitureCatalogItem item) {
// //     placedItems.add(item);
// //     notifyListeners();
// //   }

// //   void clearRoom() {
// //     placedItems.clear();
// //     notifyListeners();
// //   }
// // }


// import 'package:flutter/material.dart';
// import '../models/room_model.dart';
// import '../models/furniture_item.dart';

// class RoomProvider extends ChangeNotifier {
//   Room? _currentRoom;

//   Room? get currentRoom => _currentRoom;

//   // Create a new room
//   void createRoom(String name) {
//     _currentRoom = Room(
//       id: DateTime.now().millisecondsSinceEpoch.toString(),
//       name: name,
//       furniture: [],
//       lastModified: DateTime.now(),
//     );
//     notifyListeners();
//   }

//   // Add furniture placed in AR
//   void addPlacedFurniture({
//     required Furniture furniture,
//     required Position position,
//     required double rotation,
//     required double scale,
//   }) {
//     if (_currentRoom == null) return;

//     final placed = PlacedFurniture(
//       furniture: furniture,
//       position: position,
//       rotation: rotation,
//       scale: scale,
//     );

//     _currentRoom = Room(
//       id: _currentRoom!.id,
//       name: _currentRoom!.name,
//       furniture: [..._currentRoom!.furniture, placed],
//       lastModified: DateTime.now(),
//     );

//     notifyListeners();
//   }

//   void clearRoom() {
//     _currentRoom = null;
//     notifyListeners();
//   }
// }
