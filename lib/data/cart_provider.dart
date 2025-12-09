import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _cartItems = [];

  List<Map<String, dynamic>> get cartItems => _cartItems;

  int get totalItems => _cartItems.fold(0, (sum, item) => sum + (item['quantity'] as int));
  double get totalPrice => _cartItems.fold(0, (sum, item) => sum + (item['price'] as double) * (item['quantity'] as int));

  void addToCart(Map<String, dynamic> product) {
    final existingIndex = _cartItems.indexWhere((item) => item['id'] == product['id']);

    if (existingIndex != -1) {
      _cartItems[existingIndex]['quantity'] = (_cartItems[existingIndex]['quantity'] as int) + 1;
    } else {
      _cartItems.add({
        'id': product['id'],
        'name': product['name'],
        'price': _parsePrice(product['price']),
        'image': product['image'],
        'quantity': 1,
      });
    }
    notifyListeners();
  }

  void updateQuantity(int index, int delta) {
    if (index >= 0 && index < _cartItems.length) {
      int newQty = (_cartItems[index]['quantity'] as int) + delta;
      if (newQty <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index]['quantity'] = newQty;
      }
      notifyListeners();
    }
  }

  void removeFromCart(int productId) {
    _cartItems.removeWhere((item) => item['id'] == productId);
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  double _parsePrice(String priceString) {
    try {
      return double.parse(priceString.replaceAll('\$', ''));
    } catch (e) {
      return 0.0;
    }
  }
}