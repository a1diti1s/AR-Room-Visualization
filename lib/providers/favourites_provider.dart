import 'package:flutter/material.dart';
import '../models/furniture_item.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<FurnitureItem> _favorites = [];

  List<FurnitureItem> get favorites => _favorites;

  bool isFavorite(String furnitureId) {
    return _favorites.any((item) => item.id == furnitureId);
  }

  void toggleFavorite(FurnitureItem furniture) {
    final index = _favorites.indexWhere((item) => item.id == furniture.id);
    
    if (index >= 0) {
      _favorites.removeAt(index);
    } else {
      _favorites.add(furniture);
    }
    notifyListeners();
  }

  void removeFavorite(String furnitureId) {
    _favorites.removeWhere((item) => item.id == furnitureId);
    notifyListeners();
  }

  void clearFavorites() {
    _favorites.clear();
    notifyListeners();
  }
}