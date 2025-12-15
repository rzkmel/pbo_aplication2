// Placeholder for report_page.dart

// Laporan ringkas (total sales & profit periode)
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../services/report_service.dart';

class ReportPage extends StatefulWidget {
  const ReportPage({Key? key}) : super(key: key);

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  final _reportService = ReportService();
  DateTime from = DateTime.now().subtract(const Duration(days: 7));
  DateTime to = DateTime.now();

  double? totalSales;
  double? totalProfit;

  Future _generate() async {
    final ts = await _reportService.totalSalesAmount(from, to);
    final tp = await _reportService.totalProfit(from, to);
    setState(() {
      totalSales = ts;
      totalProfit = tp;
    });
  }

  @override
  void initState() {
    super.initState();
    _generate();
  }

  @override
  Widget build(BuildContext context) {
    final fmt = DateFormat('yyyy-MM-dd');
    return Scaffold(
      appBar: AppBar(title: const Text('Reports')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Periode: ${fmt.format(from)} — ${fmt.format(to)}'),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: _generate, child: const Text('Refresh')),
            const SizedBox(height: 16),
            Text(
              'Total Penjualan: ${totalSales != null ? totalSales!.toStringAsFixed(2) : '...'}',
            ),
            Text(
              'Total Profit: ${totalProfit != null ? totalProfit!.toStringAsFixed(2) : '...'}',
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/reports/graph'),
              child: const Text('Lihat Grafik'),
            ),
          ],
        ),
      ),
    );
  }
}
