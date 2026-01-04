// ============================================================================
// models/room_model.dart
// ============================================================================
import '../models/furniture_item.dart';


class Room {
  final String id;
  final String name;
  final List<PlacedFurniture> furniture;
  final DateTime lastModified;

  Room({
    required this.id,
    required this.name,
    required this.furniture,
    required this.lastModified,
  });
}

class PlacedFurniture {
  final FurnitureItem furniture;
  final Position position;
  final double rotation;
  final double scale;

  PlacedFurniture({
    required this.furniture,
    required this.position,
    required this.rotation,
    required this.scale,
  });
}

class Position {
  final double x;
  final double y;
  final double z;

  Position({required this.x, required this.y, required this.z});
}
