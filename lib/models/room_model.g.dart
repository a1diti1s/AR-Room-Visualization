// // GENERATED CODE - DO NOT MODIFY BY HAND

// part of 'room_model.dart';

// // **************************************************************************
// // TypeAdapterGenerator
// // **************************************************************************

// class RoomModelAdapter extends TypeAdapter<RoomModel> {
//   @override
//   final int typeId = 0;

//   @override
//   RoomModel read(BinaryReader reader) {
//     final numOfFields = reader.readByte();
//     final fields = <int, dynamic>{
//       for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
//     };
//     return RoomModel(
//       id: fields[0] as String,
//       name: fields[1] as String,
//       width: fields[2] as double,
//       height: fields[3] as double,
//       walls: (fields[4] as List?)?.cast<WallModel>(),
//       doors: (fields[5] as List?)?.cast<DoorModel>(),
//       windows: (fields[6] as List?)?.cast<WindowModel>(),
//       furniture: (fields[7] as List?)?.cast<FurnitureItem>(),
//       createdAt: fields[8] as DateTime?,
//       updatedAt: fields[9] as DateTime?,
//       thumbnailPath: fields[10] as String?,
//     );
//   }

//   @override
//   void write(BinaryWriter writer, RoomModel obj) {
//     writer
//       ..writeByte(11)
//       ..writeByte(0)
//       ..write(obj.id)
//       ..writeByte(1)
//       ..write(obj.name)
//       ..writeByte(2)
//       ..write(obj.width)
//       ..writeByte(3)
//       ..write(obj.height)
//       ..writeByte(4)
//       ..write(obj.walls)
//       ..writeByte(5)
//       ..write(obj.doors)
//       ..writeByte(6)
//       ..write(obj.windows)
//       ..writeByte(7)
//       ..write(obj.furniture)
//       ..writeByte(8)
//       ..write(obj.createdAt)
//       ..writeByte(9)
//       ..write(obj.updatedAt)
//       ..writeByte(10)
//       ..write(obj.thumbnailPath);
//   }

//   @override
//   int get hashCode => typeId.hashCode;

//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is RoomModelAdapter &&
//           runtimeType == other.runtimeType &&
//           typeId == other.typeId;
// }

// class WallModelAdapter extends TypeAdapter<WallModel> {
//   @override
//   final int typeId = 1;

//   @override
//   WallModel read(BinaryReader reader) {
//     final numOfFields = reader.readByte();
//     final fields = <int, dynamic>{
//       for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
//     };
//     return WallModel(
//       id: fields[0] as String,
//       startX: fields[1] as double,
//       startY: fields[2] as double,
//       endX: fields[3] as double,
//       endY: fields[4] as double,
//       thickness: fields[5] as double,
//     );
//   }

//   @override
//   void write(BinaryWriter writer, WallModel obj) {
//     writer
//       ..writeByte(6)
//       ..writeByte(0)
//       ..write(obj.id)
//       ..writeByte(1)
//       ..write(obj.startX)
//       ..writeByte(2)
//       ..write(obj.startY)
//       ..writeByte(3)
//       ..write(obj.endX)
//       ..writeByte(4)
//       ..write(obj.endY)
//       ..writeByte(5)
//       ..write(obj.thickness);
//   }

//   @override
//   int get hashCode => typeId.hashCode;

//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is WallModelAdapter &&
//           runtimeType == other.runtimeType &&
//           typeId == other.typeId;
// }

// class DoorModelAdapter extends TypeAdapter<DoorModel> {
//   @override
//   final int typeId = 2;

//   @override
//   DoorModel read(BinaryReader reader) {
//     final numOfFields = reader.readByte();
//     final fields = <int, dynamic>{
//       for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
//     };
//     return DoorModel(
//       id: fields[0] as String,
//       x: fields[1] as double,
//       y: fields[2] as double,
//       width: fields[3] as double,
//       rotation: fields[4] as double,
//     );
//   }

//   @override
//   void write(BinaryWriter writer, DoorModel obj) {
//     writer
//       ..writeByte(5)
//       ..writeByte(0)
//       ..write(obj.id)
//       ..writeByte(1)
//       ..write(obj.x)
//       ..writeByte(2)
//       ..write(obj.y)
//       ..writeByte(3)
//       ..write(obj.width)
//       ..writeByte(4)
//       ..write(obj.rotation);
//   }

//   @override
//   int get hashCode => typeId.hashCode;

//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is DoorModelAdapter &&
//           runtimeType == other.runtimeType &&
//           typeId == other.typeId;
// }

// class WindowModelAdapter extends TypeAdapter<WindowModel> {
//   @override
//   final int typeId = 3;

//   @override
//   WindowModel read(BinaryReader reader) {
//     final numOfFields = reader.readByte();
//     final fields = <int, dynamic>{
//       for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
//     };
//     return WindowModel(
//       id: fields[0] as String,
//       x: fields[1] as double,
//       y: fields[2] as double,
//       width: fields[3] as double,
//       rotation: fields[4] as double,
//     );
//   }

//   @override
//   void write(BinaryWriter writer, WindowModel obj) {
//     writer
//       ..writeByte(5)
//       ..writeByte(0)
//       ..write(obj.id)
//       ..writeByte(1)
//       ..write(obj.x)
//       ..writeByte(2)
//       ..write(obj.y)
//       ..writeByte(3)
//       ..write(obj.width)
//       ..writeByte(4)
//       ..write(obj.rotation);
//   }

//   @override
//   int get hashCode => typeId.hashCode;

//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is WindowModelAdapter &&
//           runtimeType == other.runtimeType &&
//           typeId == other.typeId;
// }

// class FurnitureItemAdapter extends TypeAdapter<FurnitureItem> {
//   @override
//   final int typeId = 4;

//   @override
//   FurnitureItem read(BinaryReader reader) {
//     final numOfFields = reader.readByte();
//     final fields = <int, dynamic>{
//       for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
//     };
//     return FurnitureItem(
//       id: fields[0] as String,
//       name: fields[1] as String,
//       category: fields[2] as String,
//       x: fields[3] as double,
//       y: fields[4] as double,
//       z: fields[5] as double,
//       width: fields[6] as double,
//       depth: fields[7] as double,
//       height: fields[8] as double,
//       rotation: fields[9] as double,
//       scale: fields[10] as double,
//       modelPath: fields[11] as String,
//       thumbnailPath: fields[12] as String?,
//     );
//   }

//   @override
//   void write(BinaryWriter writer, FurnitureItem obj) {
//     writer
//       ..writeByte(13)
//       ..writeByte(0)
//       ..write(obj.id)
//       ..writeByte(1)
//       ..write(obj.name)
//       ..writeByte(2)
//       ..write(obj.category)
//       ..writeByte(3)
//       ..write(obj.x)
//       ..writeByte(4)
//       ..write(obj.y)
//       ..writeByte(5)
//       ..write(obj.z)
//       ..writeByte(6)
//       ..write(obj.width)
//       ..writeByte(7)
//       ..write(obj.depth)
//       ..writeByte(8)
//       ..write(obj.height)
//       ..writeByte(9)
//       ..write(obj.rotation)
//       ..writeByte(10)
//       ..write(obj.scale)
//       ..writeByte(11)
//       ..write(obj.modelPath)
//       ..writeByte(12)
//       ..write(obj.thumbnailPath);
//   }

//   @override
//   int get hashCode => typeId.hashCode;

//   @override
//   bool operator ==(Object other) =>
//       identical(this, other) ||
//       other is FurnitureItemAdapter &&
//           runtimeType == other.runtimeType &&
//           typeId == other.typeId;
// }



// Generated file placeholder
// Hive adapter can be added later if needed
