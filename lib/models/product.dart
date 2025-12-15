// Placeholder for product.dart

import 'material_item.dart';

abstract class Product {
  int? id;
  String _name;
  double _basePrice;
  int _stock;
  String? category;

  Product({
    this.id,
    required String name,
    required double basePrice,
    required int stock,
    this.category,
  }) : _name = name,
       _basePrice = basePrice,
       _stock = stock;

  // accessors
  String get name => _name;
  double get basePrice => _basePrice;
  int get stock => _stock;

  set name(String v) => _name = v;
  set basePrice(double v) => _basePrice = v < 0 ? 0 : v;
  set stock(int v) => _stock = v < 0 ? 0 : v;

  void increaseStock(int q) {
    if (q < 0) return;
    _stock += q;
  }

  bool decreaseStock(int q) {
    if (q < 0) return false;
    if (_stock - q < 0) return false;
    _stock -= q;
    return true;
  }

  // polymorphic profit calculation
  double calculateProfit({int quantity = 1, double sellingPrice = -1});

  Map<String, dynamic> toMap();
}
