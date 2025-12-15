// Placeholder for sales_service.dart

// Service untuk logika penjualan (dipisah dari ViewModel)
import '../core/database/sales_dao.dart';
import '../core/database/product_dao.dart';
import '../models/sale.dart';

class SalesService {
  final _salesDao = SalesDao();
  final _productDao = ProductDao();

  /// Record sale: cek stok, kurangi stok, simpan transaksi.
  Future<void> recordSale(Sale s) async {
    final prod = await _productDao.getById(s.productId);
    if (prod == null) throw Exception('Product not found');
    final stock = prod['stock'] as int;
    if (stock < s.quantity) throw Exception('Not enough stock');

    await _productDao.update(s.productId, {'stock': stock - s.quantity});
    await _salesDao.insert(s.toMap());
  }

  Future<List<Map<String, dynamic>>> salesBetween(
    String fromIso,
    String toIso,
  ) async {
    return await _salesDao.getBetween(fromIso, toIso);
  }
}
