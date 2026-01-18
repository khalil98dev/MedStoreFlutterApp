class Product {
  final int id;
  final String name;
  final double price;
  final String image;
  final String category;
  final String teacher;
  final String year;
  final String lessonTitle;
  final bool isAvailable;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.category,
    required this.teacher,
    required this.year,
    required this.lessonTitle,
    required this.isAvailable,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    name: json['name'],
    price: json['price'].toDouble(),
    image: json['image'],
    category: json['category'],
    teacher: json['teacher'],
    year: json['year'],
    lessonTitle: json['lessonTitle'],
    isAvailable: json['isAvailable'] ?? true,
  );
}
