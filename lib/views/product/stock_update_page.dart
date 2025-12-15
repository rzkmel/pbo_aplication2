// Placeholder for stock_update_page.dart

// Halaman untuk menambah/mengurangi stok (purchase / manual adjust)
import 'package:flutter/material.dart';
import '../../core/database/product_dao.dart';

class StockUpdatePage extends StatefulWidget {
  final int productId;
  const StockUpdatePage({required this.productId, Key? key}) : super(key: key);

  @override
  State<StockUpdatePage> createState() => _StockUpdatePageState();
}

class _StockUpdatePageState extends State<StockUpdatePage> {
  final _qtyCtrl = TextEditingController(text: '0');
  final _productDao = ProductDao();
  Map<String, dynamic>? _product;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future _load() async {
    final p = await _productDao.getById(widget.productId);
    setState(() => _product = p);
  }

  @override
  Widget build(BuildContext context) {
    if (_product == null)
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    return Scaffold(
      appBar: AppBar(title: Text('Update Stock - ${_product!['name']}')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text('Stok saat ini: ${_product!['stock']}'),
            TextField(
              controller: _qtyCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Jumlah (positif = tambah, negatif = kurangi)',
              ),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () async {
                final delta = int.tryParse(_qtyCtrl.text) ?? 0;
                final newStock = (_product!['stock'] as int) + delta;
                if (newStock < 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Stock tidak boleh negatif')),
                  );
                  return;
                }
                await _productDao.update(widget.productId, {'stock': newStock});
                Navigator.pop(context, true);
              },
              child: const Text('Update Stok'),
            ),
          ],
        ),
      ),
    );
  }
}
