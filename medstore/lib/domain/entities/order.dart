class Order {
  final int id;
  final String date;
  final double total;
  final int items;
  final String status;

  Order({
    required this.id,
    required this.date,
    required this.total,
    required this.items,
    required this.status,
  });

  factory Order.fromJson(Map<String, dynamic> json) => Order(
    id: json['id'],
    date: json['date'],
    total: json['total'].toDouble(),
    items: json['items'],
    status: json['status'],
  );
}
