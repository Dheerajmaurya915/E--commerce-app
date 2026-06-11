import 'package:flutter/material.dart';

import 'models/product_model.dart';
import '../../service/product_service.dart';

class ProductProvider extends ChangeNotifier {
  final ProductService _productService = ProductService();

  bool _isLoading = false;
  String? _errorMessage;
  List<ProductModel> _products = [];

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  List<ProductModel> get products => _products;

  Future<void> fetchProducts() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _products = await _productService.fetchProducts();
    } catch (e) {
      _errorMessage = 'Failed to load products';
    }

    _isLoading = false;
    notifyListeners();
  }
}