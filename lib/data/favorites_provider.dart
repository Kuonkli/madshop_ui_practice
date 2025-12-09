import 'package:flutter/foundation.dart';

class FavoritesProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _favoriteProducts = [];

  List<Map<String, dynamic>> get favoriteProducts => _favoriteProducts;

  bool isFavorite(int productId) {
    return _favoriteProducts.any((product) => product['id'] == productId);
  }

  void toggleFavorite(Map<String, dynamic> product) {
    if (isFavorite(product['id'])) {
      _favoriteProducts.removeWhere((p) => p['id'] == product['id']);
    } else {
      _favoriteProducts.add({...product, 'is_favorite': true});
    }
    notifyListeners();
  }

  void removeFromFavorites(int productId) {
    _favoriteProducts.removeWhere((product) => product['id'] == productId);
    notifyListeners();
  }
}