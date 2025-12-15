// Placeholder for sales_history_page.dart

// Halaman riwayat penjualan
import 'package:flutter/material.dart';
import '../../core/database/sales_dao.dart';

class SalesHistoryPage extends StatefulWidget {
  const SalesHistoryPage({Key? key}) : super(key: key);

  @override
  State<SalesHistoryPage> createState() => _SalesHistoryPageState();
}

class _SalesHistoryPageState extends State<SalesHistoryPage> {
  final _salesDao = SalesDao();
  List<Map<String, dynamic>> rows = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future _load() async {
    // ambil semua sales (simple)
    final db = await _salesDao.getBetween(
      '0000-01-01T00:00:00',
      DateTime.now().toIso8601String(),
    );
    setState(() => rows = db);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sales History')),
      body: ListView.builder(
        itemCount: rows.length,
        itemBuilder: (_, i) {
          final r = rows[i];
          return ListTile(
            title: Text(
              'Product ID: ${r['product_id']} — Qty: ${r['quantity']}',
            ),
            subtitle: Text('Price: ${r['price']} • Date: ${r['date']}'),
          );
        },
      ),
    );
  }
}
