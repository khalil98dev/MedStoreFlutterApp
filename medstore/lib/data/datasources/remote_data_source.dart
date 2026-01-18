class RemoteDataSource {
  Future<Map<String, dynamic>> login(String username, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    if (username == 'admin' && password == '0') {
      return {
        'success': true,
        'user': {
          'id': 1,
          'name': 'Admin User',
          'email': 'admin@example.com',
          'phone': '+1234567890',
        },
      };
    }
    return {'success': false, 'message': 'Invalid credentials'};
  }

  Future<List<Map<String, dynamic>>> fetchProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': 1,
        'name': 'Mathematics - Algebra',
        'price': 15.99,
        'image': '📐',
        'category': 'Mathematics',
        'teacher': 'Dr. Ahmed Hassan',
        'year': '2024',
        'lessonTitle': 'Advanced Algebra Concepts',
        'isAvailable': true,
      },
      {
        'id': 2,
        'name': 'Physics - Mechanics',
        'price': 18.99,
        'image': '⚛️',
        'category': 'Physics',
        'teacher': 'Prof. Sarah Johnson',
        'year': '2024',
        'lessonTitle': 'Classical Mechanics Fundamentals',
        'isAvailable': true,
      },
      {
        'id': 3,
        'name': 'Chemistry - Organic',
        'price': 16.99,
        'image': '🧪',
        'category': 'Chemistry',
        'teacher': 'Dr. Mohammed Ali',
        'year': '2023',
        'lessonTitle': 'Organic Chemistry Basics',
        'isAvailable': false,
      },
      {
        'id': 4,
        'name': 'English Literature',
        'price': 12.99,
        'image': '📚',
        'category': 'Literature',
        'teacher': 'Ms. Emily Brown',
        'year': '2024',
        'lessonTitle': 'Shakespeare Analysis',
        'isAvailable': true,
      },
      {
        'id': 5,
        'name': 'Biology - Genetics',
        'price': 17.99,
        'image': '🧬',
        'category': 'Biology',
        'teacher': 'Dr. James Wilson',
        'year': '2024',
        'lessonTitle': 'Introduction to Genetics',
        'isAvailable': true,
      },
      {
        'id': 6,
        'name': 'History - Ancient',
        'price': 14.99,
        'image': '🏛️',
        'category': 'History',
        'teacher': 'Prof. Lisa Chen',
        'year': '2023',
        'lessonTitle': 'Ancient Civilizations',
        'isAvailable': true,
      },
    ];
  }

  Future<List<Map<String, dynamic>>> fetchPayments() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': 1,
        'date': '2024-01-15',
        'amount': 299.99,
        'method': 'Credit Card',
        'status': 'Completed',
      },
      {
        'id': 2,
        'date': '2024-01-10',
        'amount': 149.50,
        'method': 'PayPal',
        'status': 'Completed',
      },
      {
        'id': 3,
        'date': '2024-01-05',
        'amount': 89.99,
        'method': 'Credit Card',
        'status': 'Pending',
      },
    ];
  }

  Future<List<Map<String, dynamic>>> fetchOrders() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': 1001,
        'date': '2024-01-15',
        'total': 299.99,
        'items': 3,
        'status': 'Delivered',
      },
      {
        'id': 1002,
        'date': '2024-01-10',
        'total': 149.50,
        'items': 2,
        'status': 'Shipped',
      },
      {
        'id': 1003,
        'date': '2024-01-05',
        'total': 89.99,
        'items': 1,
        'status': 'Processing',
      },
    ];
  }

  Future<Map<String, dynamic>> submitOrder(double total, int itemCount) async {
    await Future.delayed(const Duration(seconds: 1));
    return {
      'success': true,
      'orderId': DateTime.now().millisecondsSinceEpoch,
      'message': 'Order placed successfully!',
    };
  }
}
