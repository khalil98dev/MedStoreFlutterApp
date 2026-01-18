import '../../domain/entities/user.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/payment.dart';
import '../../domain/entities/order.dart';
import '../datasources/remote_data_source.dart';

class Repository {
  final RemoteDataSource _dataSource = RemoteDataSource();

  Future<User?> login(String username, String password) async {
    final result = await _dataSource.login(username, password);
    if (result['success']) {
      return User.fromJson(result['user']);
    }
    return null;
  }

  Future<List<Product>> getProducts() async {
    final data = await _dataSource.fetchProducts();
    return data.map((json) => Product.fromJson(json)).toList();
  }

  Future<List<Payment>> getPayments() async {
    final data = await _dataSource.fetchPayments();
    return data.map((json) => Payment.fromJson(json)).toList();
  }

  Future<List<Order>> getOrders() async {
    final data = await _dataSource.fetchOrders();
    return data.map((json) => Order.fromJson(json)).toList();
  }

  Future<int?> placeOrder(double total, int itemCount) async {
    final result = await _dataSource.submitOrder(total, itemCount);
    if (result['success']) {
      return result['orderId'];
    }
    return null;
  }
}
