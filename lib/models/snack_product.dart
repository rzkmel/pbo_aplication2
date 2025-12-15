// Placeholder for snack_product.dart

import 'product.dart';
import 'material_item.dart';

class SnackProduct extends Product {
  List<MaterialItem> ingredients = [];
  DateTime? expirationDate;

  SnackProduct({
    int? id,
    required String name,
    required double basePrice,
    required int stock,
    String? category,
    this.expirationDate,
  }) : super(
         id: id,
         name: name,
         basePrice: basePrice,
         stock: stock,
         category: category,
       );

  void addIngredient(String name, int qty, double price) {
    ingredients.add(MaterialItem(name: name, quantity: qty, unitPrice: price));
  }

  double get ingredientsCost =>
      ingredients.fold(0.0, (p, m) => p + m.totalCost);

  bool get isExpired {
    if (expirationDate == null) return false;
    return DateTime.now().isAfter(expirationDate!);
  }

  @override
  double calculateProfit({int quantity = 1, double sellingPrice = -1}) {
    final sp = sellingPrice < 0 ? basePrice : sellingPrice;
    final cost = ingredientsCost;
    return (sp - cost) * quantity;
  }

  @override
  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'type': 'snack',
    'base_price': basePrice,
    'stock': stock,
    'category': category,
  };
}
