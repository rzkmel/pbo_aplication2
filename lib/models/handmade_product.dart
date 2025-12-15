// Placeholder for handmade_product.dart

import 'product.dart';
import 'material_item.dart';

class HandmadeProduct extends Product {
  List<MaterialItem> materials = [];
  double laborCost = 0.0;

  HandmadeProduct({
    int? id,
    required String name,
    required double basePrice,
    required int stock,
    String? category,
    this.laborCost = 0.0,
  }) : super(
         id: id,
         name: name,
         basePrice: basePrice,
         stock: stock,
         category: category,
       );

  // overloading addMaterial
  void addMaterial(String name) {
    materials.add(MaterialItem(name: name, quantity: 1, unitPrice: 0.0));
  }

  void addMaterialWithDetails(String name, int quantity, double price) {
    materials.add(
      MaterialItem(name: name, quantity: quantity, unitPrice: price),
    );
  }

  double get materialsCost => materials.fold(0.0, (p, m) => p + m.totalCost);

  @override
  double calculateProfit({int quantity = 1, double sellingPrice = -1}) {
    final sp = sellingPrice < 0 ? basePrice : sellingPrice;
    final cost = materialsCost + laborCost;
    return (sp - cost) * quantity;
  }

  @override
  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'type': 'handmade',
    'base_price': basePrice,
    'stock': stock,
    'category': category,
  };
}
