import '../models/furniture_item.dart';

class FurnitureData {
  static List<FurnitureItem> getFurnitureList() {
    return [
      FurnitureItem(
        id: '1',
        name: 'POÄNG Armchair',
        category: 'Chairs',
        // price: 79.99,
        description: 'Layer-glued bent birch frame gives comfortable resilience.',
        imageUrl: 'https://www.ikea.com/us/en/images/products/poaeng-armchair-birch-veneer-hillared-anthracite__0595430_pe596396_s5.jpg',
        modelUrl: 'https://github.com/KhronosGroup/glTF-Sample-Models/raw/master/2.0/Chair/glTF/Chair.gltf',
        colors: ['Beige', 'Black', 'Gray'],
        dimensions: {'width': 68, 'depth': 82, 'height': 100},
      ),
      FurnitureItem(
        id: '2',
        name: 'KALLAX Shelf Unit',
        category: 'Storage',
        // price: 49.99,
        description: 'Standing or lying, against the wall or to divide the room.',
        imageUrl: 'https://www.ikea.com/us/en/images/products/kallax-shelf-unit-white__0644757_pe702939_s5.jpg',
        modelUrl: 'https://github.com/KhronosGroup/glTF-Sample-Models/raw/master/2.0/Box/glTF/Box.gltf',
        colors: ['White', 'Black-Brown', 'Oak'],
        dimensions: {'width': 77, 'depth': 39, 'height': 147},
      ),
      FurnitureItem(
        id: '3',
        name: 'HEMNES Coffee Table',
        category: 'Tables',
        // price: 149.99,
        description: 'Solid wood has a natural feel. Separate shelf for magazines.',
        imageUrl: 'https://www.ikea.com/us/en/images/products/hemnes-coffee-table-white-stain__0318214_pe513997_s5.jpg',
        modelUrl: 'https://github.com/KhronosGroup/glTF-Sample-Models/raw/master/2.0/Table/glTF/Table.gltf',
        colors: ['White Stain', 'Black-Brown'],
        dimensions: {'width': 118, 'depth': 75, 'height': 46},
      ),
      FurnitureItem(
        id: '4',
        name: 'BILLY Bookcase',
        category: 'Storage',
        // price: 59.99,
        description: 'Adjustable shelves can be arranged according to your needs.',
        imageUrl: 'https://www.ikea.com/us/en/images/products/billy-bookcase-white__0625599_pe692385_s5.jpg',
        modelUrl: 'https://github.com/KhronosGroup/glTF-Sample-Models/raw/master/2.0/Box/glTF/Box.gltf',
        colors: ['White', 'Black-Brown', 'Oak'],
        dimensions: {'width': 80, 'depth': 28, 'height': 202},
      ),
      FurnitureItem(
        id: '5',
        name: 'EKTORP Sofa',
        category: 'Sofas',
        // price: 449.99,
        description: 'A timeless design that stays beautiful year after year.',
        imageUrl: 'https://www.ikea.com/us/en/images/products/ektorp-sofa-lofallet-beige__0818625_pe774488_s5.jpg',
        modelUrl: 'https://github.com/KhronosGroup/glTF-Sample-Models/raw/master/2.0/Chair/glTF/Chair.gltf',
        colors: ['Beige', 'Gray', 'Dark Gray'],
        dimensions: {'width': 218, 'depth': 88, 'height': 88},
      ),
      FurnitureItem(
        id: '6',
        name: 'LACK Side Table',
        category: 'Tables',
        // price: 9.99,
        description: 'Easy to assemble. Lightweight and easy to move.',
        imageUrl: 'https://www.ikea.com/us/en/images/products/lack-side-table-white__0086715_pe217015_s5.jpg',
        modelUrl: 'https://github.com/KhronosGroup/glTF-Sample-Models/raw/master/2.0/Table/glTF/Table.gltf',
        colors: ['White', 'Black', 'Oak'],
        dimensions: {'width': 55, 'depth': 55, 'height': 45},
      ),
    ];
  }

  static List<String> getCategories() {
    return ['All', 'Chairs', 'Tables', 'Sofas', 'Storage', 'Beds'];
  }
}