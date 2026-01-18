import 'package:flutter/material.dart';
import '../../data/repository/repository.dart';
import '../../domain/entities/payment.dart';

class PaymentController extends ChangeNotifier {
  final Repository _repository = Repository();

  List<Payment> _payments = [];
  bool _isLoading = false;

  List<Payment> get payments => _payments;
  bool get isLoading => _isLoading;

  Future<void> loadPayments() async {
    _isLoading = true;
    notifyListeners();

    _payments = await _repository.getPayments();

    _isLoading = false;
    notifyListeners();
  }
}
