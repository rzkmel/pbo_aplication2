// product_viewmodel.dart

import 'package:flutter/material.dart';
import '../services/product_service.dart';

class ProductViewModel with ChangeNotifier {
  final _service = ProductService();
  List<Map<String, dynamic>> products = [];

  Future<void> load() async {
    products = await _service.listAll();
    notifyListeners();
  }

  Future<int> add(Map<String, dynamic> p) async {
    final id = await _service.createProduct(p);
    await load();
    return id;
  }

  Future<Map<String, dynamic>?> get(int id) async {
    return await _service.get(id);
  }
}
