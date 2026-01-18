class Payment {
  final int id;
  final String date;
  final double amount;
  final String method;
  final String status;

  Payment({
    required this.id,
    required this.date,
    required this.amount,
    required this.method,
    required this.status,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
    id: json['id'],
    date: json['date'],
    amount: json['amount'].toDouble(),
    method: json['method'],
    status: json['status'],
  );
}
