// Placeholder for report_service.dart

// Service untuk generate laporan sederhana
import 'package:intl/intl.dart';
import '../core/database/sales_dao.dart';
import '../core/database/profit_dao.dart';

class ReportService {
  final _salesDao = SalesDao();
  final _profitDao = ProfitDao();

  // total sales (amount) for period
  Future<double> totalSalesAmount(DateTime from, DateTime to) async {
    final f = from.toIso8601String();
    final t = to.toIso8601String();
    final rows = await _salesDao.getBetween(f, t);
    double total = 0;
    for (final r in rows) {
      total += (r['price'] as num).toDouble() * (r['quantity'] as int);
    }
    return total;
  }

  // total profit for period (aggregate profit_logs)
  Future<double> totalProfit(DateTime from, DateTime to) async {
    final f = from.toIso8601String();
    final t = to.toIso8601String();
    final rows = await _profitDao.getBetween(f, t);
    double total = 0;
    for (final r in rows) {
      total += (r['profit'] as num).toDouble();
    }
    return total;
  }

  // helper: format date short
  String formatShort(DateTime d) => DateFormat('yyyy-MM-dd').format(d);
}
