import 'package:flutter/material.dart';
import '../../data/repository/repository.dart';
import '../../domain/entities/order.dart';

class OrderController extends ChangeNotifier {
  final Repository _repository = Repository();

  List<Order> _orders = [];
  bool _isLoading = false;

  List<Order> get orders => _orders;
  bool get isLoading => _isLoading;

  Future<void> loadOrders() async {
    _isLoading = true;
    notifyListeners();

    _orders = await _repository.getOrders();

    _isLoading = false;
    notifyListeners();
  }
}
