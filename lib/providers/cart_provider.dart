import 'package:flutter/material.dart';
import '../data/models/product_model.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  List<CartItem> get itemsList => _items.values.toList();
  
  int get totalItems => _items.values.fold(0, (sum, item) => sum + item.quantity);
  
  double get subtotal => _items.values.fold(0, (sum, item) => sum + (item.product.price * item.quantity));

  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items[product.id] = CartItem(product: product, quantity: 1);
    }
    notifyListeners();
  }

  void removeFromCart(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void updateQuantity(String productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
    } else if (_items.containsKey(productId)) {
      _items[productId]!.quantity = quantity;
      notifyListeners();
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}

class CartItem {
  final Product product;
  int quantity;
  
  CartItem({required this.product, required this.quantity});
}