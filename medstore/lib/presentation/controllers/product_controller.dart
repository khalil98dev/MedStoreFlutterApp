import 'package:flutter/material.dart';
import '../../data/repository/repository.dart';
import '../../domain/entities/product.dart';

class ProductController extends ChangeNotifier {
  final Repository _repository = Repository();

  List<Product> _products = [];
  bool _isLoading = false;

  List<Product> get products => _products;
  bool get isLoading => _isLoading;

  Future<void> loadProducts() async {
    _isLoading = true;
    notifyListeners();

    _products = await _repository.getProducts();

    _isLoading = false;
    notifyListeners();
  }
}
