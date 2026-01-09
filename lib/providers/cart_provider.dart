import 'package:flutter/material.dart';
import '../models/furniture_item.dart';

class CartItem {
  final FurnitureItem furniture;
  int quantity;
  String selectedColor;

  CartItem({
    required this.furniture,
    this.quantity = 1,
    required this.selectedColor,
  });
}

class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  // double get totalPrice => _items.fold(
  //     0, (sum, item) => sum + (item.furniture.price * item.quantity));

  void addItem(FurnitureItem furniture, String color) {
    final existingIndex = _items.indexWhere(
        (item) => item.furniture.id == furniture.id && item.selectedColor == color);

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(
        furniture: furniture,
        selectedColor: color,
      ));
    }
    notifyListeners();
  }

  void removeItem(String furnitureId, String color) {
    _items.removeWhere(
        (item) => item.furniture.id == furnitureId && item.selectedColor == color);
    notifyListeners();
  }

  void updateQuantity(String furnitureId, String color, int quantity) {
    final index = _items.indexWhere(
        (item) => item.furniture.id == furnitureId && item.selectedColor == color);
    if (index >= 0) {
      if (quantity <= 0) {
        _items.removeAt(index);
      } else {
        _items[index].quantity = quantity;
      }
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }

  bool isInCart(String furnitureId, String color) {
    return _items.any((item) =>
        item.furniture.id == furnitureId && item.selectedColor == color);
  }
}