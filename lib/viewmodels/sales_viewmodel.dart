// Placeholder for sales_viewmodel.dart

import 'package:flutter/material.dart';
import '../core/database/sales_dao.dart';
import '../models/sale.dart';
import '../core/database/product_dao.dart';

class SalesViewModel with ChangeNotifier {
  final _salesDao = SalesDao();
  final _productDao = ProductDao();

  Future<void> recordSale(Sale s) async {
    // check stock
    final prod = await _productDao.getById(s.productId);
    if (prod == null) throw Exception('Product not found');
    final stock = prod['stock'] as int;
    if (stock < s.quantity) throw Exception('Not enough stock');

    // reduce stock
    await _productDao.update(s.productId, {'stock': stock - s.quantity});

    // insert sale
    await _salesDao.insert(s.toMap());
    notifyListeners();
  }
}
