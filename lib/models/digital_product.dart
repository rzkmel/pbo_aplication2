// Placeholder for digital_product.dart

import 'product.dart';

class DigitalProduct extends Product {
  String version = '';
  double extraPrice = 0.0;

  DigitalProduct({
    int? id,
    required String name,
    required double basePrice,
    required int stock,
    String? category,
  }) : super(
         id: id,
         name: name,
         basePrice: basePrice,
         stock: stock,
         category: category,
       );

  void setVersion(String v) {
    version = v;
  }

  void setVersionWithExtra(String v, double extra) {
    version = v;
    extraPrice = extra;
  }

  @override
  double calculateProfit({int quantity = 1, double sellingPrice = -1}) {
    final sp = sellingPrice < 0 ? basePrice + extraPrice : sellingPrice;
    // production cost ~ 0 after creation
    return sp * quantity;
  }

  @override
  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'type': 'digital',
    'base_price': basePrice,
    'stock': stock,
    'category': category,
  };
}
