// // import 'package:flutter/material.dart';
// // import '../data/furniture_catalog.dart';
// // import '../models/furniture_model.dart';

// // class FurnitureProvider extends ChangeNotifier {
// //   List<FurnitureCatalogItem> _items = FurnitureCatalog.getAllItems();
// //   String _category = 'all';

// //   List<FurnitureCatalogItem> get items {
// //     if (_category == 'all') return _items;
// //     return _items.where((e) => e.category == _category).toList();
// //   }

// //   void setCategory(String category) {
// //     _category = category;
// //     notifyListeners();
// //   }
// // }


// import 'package:flutter/material.dart';
// import '../data/furniture_catalog.dart';
// import '../models/furniture_item.dart';

// class FurnitureProvider extends ChangeNotifier {
//   final List<Furniture> _allFurniture =
//       FurnitureCatalog.getAllFurniture();

//   Furniture? _selectedFurniture;
//   String? _selectedCategory;

//   List<Furniture> get allFurniture => _allFurniture;
//   Furniture? get selectedFurniture => _selectedFurniture;
//   String? get selectedCategory => _selectedCategory;

//   List<String> get categories =>
//       FurnitureCatalog.getCategories();

//   List<Furniture> get filteredFurniture {
//     if (_selectedCategory == null) return _allFurniture;
//     return FurnitureCatalog.getFurnitureByCategory(_selectedCategory!);
//   }

//   void selectCategory(String category) {
//     _selectedCategory = category;
//     notifyListeners();
//   }

//   void clearCategory() {
//     _selectedCategory = null;
//     notifyListeners();
//   }

//   void selectFurniture(Furniture furniture) {
//     _selectedFurniture = furniture;
//     notifyListeners();
//   }

//   void clearSelectedFurniture() {
//     _selectedFurniture = null;
//     notifyListeners();
//   }
// }
