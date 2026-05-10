import 'package:flutter/material.dart';
import '../data/models/product_model.dart';

class FavoritesProvider extends ChangeNotifier {
  final Set<String> _favoriteIds = {};

  Set<String> get favoriteIds => _favoriteIds;
  
  int get favoritesCount => _favoriteIds.length;

  bool isFavorite(String productId) => _favoriteIds.contains(productId);

  void addToFavorites(Product product) {
    if (!_favoriteIds.contains(product.id)) {
      _favoriteIds.add(product.id);
      product.isFavorite = true;
      notifyListeners();
    }
  }

  void removeFromFavorites(String productId, {Product? product}) {
    if (_favoriteIds.contains(productId)) {
      _favoriteIds.remove(productId);
      if (product != null) {
        product.isFavorite = false;
      }
      notifyListeners();
    }
  }

  void toggleFavorite(Product product) {
    if (_favoriteIds.contains(product.id)) {
      removeFromFavorites(product.id, product: product);
    } else {
      addToFavorites(product);
    }
  }

  List<Product> getFavoriteProducts(List<Product> allProducts) {
    return allProducts.where((p) => _favoriteIds.contains(p.id)).toList();
  }
}