// Placeholder for product_detail_page.dart

// Halaman detail produk sederhana
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/product_viewmodel.dart';

class ProductDetailPage extends StatelessWidget {
  final int productId;
  const ProductDetailPage({required this.productId, Key? key})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<ProductViewModel>(context, listen: false);
    return FutureBuilder<Map<String, dynamic>?>(
      future: vm.get(productId),
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done)
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        final p = snap.data;
        if (p == null)
          return Scaffold(body: Center(child: Text('Produk tidak ditemukan')));
        return Scaffold(
          appBar: AppBar(title: Text(p['name'] ?? 'Detail Produk')),
          body: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nama: ${p['name']}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text('Tipe: ${p['type']}'),
                const SizedBox(height: 8),
                Text('Kategori: ${p['category'] ?? '-'}'),
                const SizedBox(height: 8),
                Text('Harga dasar: ${p['base_price']}'),
                const SizedBox(height: 8),
                Text('Stock: ${p['stock']}'),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    // route ke add material page (implementasi ada di structure)
                    Navigator.pushNamed(
                      context,
                      '/product/${productId}/add_material',
                    );
                  },
                  child: const Text('Tambah Material / Bahan'),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(
                      context,
                      '/product/${productId}/stock_update',
                    );
                  },
                  child: const Text('Update Stock'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
