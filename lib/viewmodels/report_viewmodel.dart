// Placeholder for report_viewmodel.dart

import '../models/profit_log.dart';

class ReportViewModel {
  final List<ProfitLog> logs = [];

  double get totalRevenue => logs.fold(0, (s, e) => s + e.revenue);
  double get totalCost => logs.fold(0, (s, e) => s + e.cost);
  double get totalProfit => logs.fold(0, (s, e) => s + e.profit);
}
