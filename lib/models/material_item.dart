// Placeholder for material_item.dart

class MaterialItem {
  int? id;
  int? productId;
  String name;
  int quantity;
  double unitPrice;

  MaterialItem({
    this.id,
    this.productId,
    required this.name,
    required this.quantity,
    required this.unitPrice,
  });

  double get totalCost => quantity * unitPrice;

  Map<String, dynamic> toMap() => {
    'id': id,
    'product_id': productId,
    'name': name,
    'quantity': quantity,
    'unit_price': unitPrice,
  };

  factory MaterialItem.fromMap(Map<String, dynamic> m) => MaterialItem(
    id: m['id'] as int?,
    productId: m['product_id'] as int?,
    name: m['name'] as String,
    quantity: m['quantity'] as int,
    unitPrice: (m['unit_price'] as num).toDouble(),
  );
}
