// Placeholder for profit_log.dart

class ProfitLog {
  final String id;
  final String productId;
  final double revenue;
  final double cost;
  final double profit;
  final DateTime timestamp;

  ProfitLog({
    required this.id,
    required this.productId,
    required this.revenue,
    required this.cost,
    required this.profit,
    required this.timestamp,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'productId': productId,
    'revenue': revenue,
    'cost': cost,
    'profit': profit,
    'timestamp': timestamp.toIso8601String(),
  };
}
