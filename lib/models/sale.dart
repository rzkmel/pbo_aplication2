// Placeholder for sale.dart

class Sale {
  int? id;
  int productId;
  int quantity;
  double price;
  DateTime date;
  String? note;

  Sale({
    this.id,
    required this.productId,
    required this.quantity,
    required this.price,
    DateTime? date,
    this.note,
  }) : date = date ?? DateTime.now();

  Map<String, dynamic> toMap() => {
    'id': id,
    'product_id': productId,
    'quantity': quantity,
    'price': price,
    'date': date.toIso8601String(),
    'note': note,
  };

  factory Sale.fromMap(Map<String, dynamic> m) => Sale(
    id: m['id'] as int?,
    productId: m['product_id'] as int,
    quantity: m['quantity'] as int,
    price: (m['price'] as num).toDouble(),
    date: DateTime.parse(m['date'] as String),
    note: m['note'] as String?,
  );
}
