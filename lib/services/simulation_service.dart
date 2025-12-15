// Placeholder for simulation_service.dart

// Service untuk simulasi profit tanpa menyimpan ke DB
import '../models/product.dart';

class SimulationService {
  /// Simulasi profit: memanggil calculateProfit pada Product
  /// product: object (Handmade/Digital/Snack)
  /// qty: jumlah untuk simulasi
  /// sellingPriceOverride: jika diberikan, dipakai sebagai harga jual sementara
  double simulateProfit(
    Product product, {
    int qty = 1,
    double? sellingPriceOverride,
  }) {
    final sp = sellingPriceOverride ?? -1;
    return product.calculateProfit(quantity: qty, sellingPrice: sp);
  }
}
