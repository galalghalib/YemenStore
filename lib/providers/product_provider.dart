import 'package:flutter/material.dart';
import '../data/models/product_model.dart';
import '../data/dummy/products_data.dart';

class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];

  List<Product> get allProducts => _products;

  ProductProvider() {
    _products = List.from(dummyProducts);
  }

  List<Product> getProductsByCategory(String categoryId) {
    return _products.where((p) => p.categoryId == categoryId).toList();
  }

  List<Product> searchProducts(String query) {
    if (query.isEmpty) return _products;
    return _products.where((p) => p.name.contains(query)).toList();
  }

  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
}