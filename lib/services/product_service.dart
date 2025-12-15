// Placeholder for product_service.dart

import '../models/handmade_product.dart';
import '../models/digital_product.dart';
import '../models/snack_product.dart';
import '../core/database/product_dao.dart';
import '../core/database/material_dao.dart';
import '../models/product.dart';

class ProductService {
  final _productDao = ProductDao();
  final _materialDao = MaterialDao();

  Future<int> createProduct(Map<String, dynamic> map) async =>
      _productDao.insert(map);

  Future<List<Map<String, dynamic>>> listAll() async => _productDao.getAll();

  Future<Map<String, dynamic>?> get(int id) => _productDao.getById(id);

  Future<int> addMaterial(
    int productId,
    String name,
    int qty,
    double price,
  ) async {
    return await _materialDao.insert({
      'product_id': productId,
      'name': name,
      'quantity': qty,
      'unit_price': price,
    });
  }

  // build product object from map (simplified)
  Future<Product?> buildProductFromMap(Map<String, dynamic> map) async {
    final type = map['type'] as String;
    if (type == 'handmade') {
      return HandmadeProduct(
        id: map['id'] as int,
        name: map['name'],
        basePrice: (map['base_price'] as num).toDouble(),
        stock: map['stock'] as int,
        category: map['category'],
      );
    }
    if (type == 'digital') {
      return DigitalProduct(
        id: map['id'] as int,
        name: map['name'],
        basePrice: (map['base_price'] as num).toDouble(),
        stock: map['stock'] as int,
        category: map['category'],
      );
    }
    if (type == 'snack') {
      return SnackProduct(
        id: map['id'] as int,
        name: map['name'],
        basePrice: (map['base_price'] as num).toDouble(),
        stock: map['stock'] as int,
        category: map['category'],
      );
    }
    return null;
  }
}
