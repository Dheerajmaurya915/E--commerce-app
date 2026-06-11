import 'package:flutter/material.dart';

import '../product/models/product_model.dart';
import 'model/cart_item_model.dart';

class CartProvider extends ChangeNotifier {
  final List<CartItemModel> _cartItems = [];

  List<CartItemModel> get cartItems => _cartItems;

  int get totalItems {
    int total = 0;

    for (var item in _cartItems) {
      total += item.quantity;
    }

    return total;
  }

  double get totalAmount {
    double total = 0;

    for (var item in _cartItems) {
      total += item.totalPrice;
    }

    return total;
  }

  int getProductQuantity(int productId) {
    final index = _cartItems.indexWhere(
          (item) => item.product.id == productId,
    );

    if (index >= 0) {
      return _cartItems[index].quantity;
    }

    return 0;
  }

  void addToCart(ProductModel product, int quantity) {
    final index = _cartItems.indexWhere(
          (item) => item.product.id == product.id,
    );

    if (index >= 0) {
      _cartItems[index].quantity += quantity;
    } else {
      _cartItems.add(
        CartItemModel(
          product: product,
          quantity: quantity,
        ),
      );
    }

    notifyListeners();
  }


  void deleteProduct(ProductModel product, int quantity) {
    final index = _cartItems.indexWhere(
          (item) => item.product.id == product.id,
    );

    if (index >= 0) {
      _cartItems[index].quantity -= quantity;
    } else {
      _cartItems.add(
        CartItemModel(
          product: product,
          quantity: quantity,
        ),
      );
    }

    notifyListeners();
  }

  void increaseQuantity(int productId) {
    final index = _cartItems.indexWhere(
          (item) => item.product.id == productId,
    );

    if (index >= 0) {
      _cartItems[index].quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(int productId) {
    final index = _cartItems.indexWhere(
          (item) => item.product.id == productId,
    );

    if (index >= 0) {
      if (_cartItems[index].quantity > 1) {
        _cartItems[index].quantity--;
      } else {
        _cartItems.removeAt(index);
      }

      notifyListeners();
    }
  }

  void removeItem(int productId) {
    _cartItems.removeWhere(
          (item) => item.product.id == productId,
    );

    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }
}