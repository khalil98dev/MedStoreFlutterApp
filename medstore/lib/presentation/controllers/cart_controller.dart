import 'package:flutter/material.dart';
import '../../data/repository/repository.dart';
import '../../domain/entities/cart_item.dart'; // Using this CartItem
import '../../domain/entities/product.dart';

class CartController extends ChangeNotifier {
  final Repository _repository = Repository();

  final List<CartItem> _items = [];
  bool _isPlacingOrder = false;

  List<CartItem> get items => _items;
  bool get isPlacingOrder => _isPlacingOrder;

  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);

  double get total => _items.fold(0, (sum, item) => sum + item.totalPrice);

  void addToCart(Product product) {
    final index = _items.indexWhere((item) => item.product.id == product.id);

    if (index >= 0) {
      _items[index].quantity++;
    } else {
      _items.add(CartItem(product: product, quantity: 1));
    }

    notifyListeners();
  }

  void removeFromCart(Product product, {bool removeAll = false}) {
    final index = _items.indexWhere((item) => item.product.id == product.id);

    if (index != -1) {
      if (removeAll || _items[index].quantity == 1) {
        _items.removeAt(index);
      } else {
        _items[index].quantity--;
      }
      notifyListeners();
    }
  }

  void updateQuantity(int productId, int quantity) {
    final index = _items.indexWhere((item) => item.product.id == productId);

    if (index == -1) return;

    if (quantity <= 0) {
      _items.removeAt(index);
    } else {
      _items[index].quantity = quantity;
    }

    notifyListeners();
  }

  Future<int?> placeOrder() async {
    if (_items.isEmpty) return null;

    _isPlacingOrder = true;
    notifyListeners();

    final orderId = await _repository.placeOrder(total, _items.length);

    _isPlacingOrder = false;

    if (orderId != null) {
      _items.clear();
    }

    notifyListeners();
    return orderId;
  }
}

// REMOVE THIS - it's already defined in '../../domain/entities/cart_item.dart'
// class CartItem {
//   final dynamic product;
//   int quantity;
//
//   CartItem({required this.product, required this.quantity});
// }
